import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/quote.dart';
import '../models/client_info.dart';
import '../models/line_item.dart';
import '../models/quote_status.dart';
import '../services/quote_storage_service.dart';
import '../utils/formatters.dart';
import 'quote_preview_screen.dart';

class QuoteFormScreen extends StatefulWidget {
  final Quote? existingQuote;

  const QuoteFormScreen({super.key, this.existingQuote});

  @override
  State<QuoteFormScreen> createState() => _QuoteFormScreenState();
}

class _QuoteFormScreenState extends State<QuoteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _storageService = QuoteStorageService();
  final _uuid = const Uuid();

  // Client Info Controllers
  late TextEditingController _clientNameController;
  late TextEditingController _clientAddressController;
  late TextEditingController _clientReferenceController;

  // Quote data
  late String _quoteId;
  late List<LineItem> _lineItems;
  late QuoteStatus _status;
  late DateTime _createdAt;
  bool _isTaxInclusive = false;

  @override
  void initState() {
    super.initState();

    if (widget.existingQuote != null) {
      // Edit existing quote
      final quote = widget.existingQuote!;
      _quoteId = quote.id;
      _clientNameController = TextEditingController(
        text: quote.clientInfo.name,
      );
      _clientAddressController = TextEditingController(
        text: quote.clientInfo.address,
      );
      _clientReferenceController = TextEditingController(
        text: quote.clientInfo.reference,
      );
      _lineItems = List.from(quote.lineItems);
      _status = quote.status;
      _createdAt = quote.createdAt;
      _isTaxInclusive = quote.isTaxInclusive;
    } else {
      // New quote
      _quoteId = _uuid.v4();
      _clientNameController = TextEditingController();
      _clientAddressController = TextEditingController();
      _clientReferenceController = TextEditingController();
      _lineItems = [_createNewLineItem()];
      _status = QuoteStatus.draft;
      _createdAt = DateTime.now();
    }
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _clientAddressController.dispose();
    _clientReferenceController.dispose();
    super.dispose();
  }

  LineItem _createNewLineItem() {
    return LineItem(
      id: _uuid.v4(),
      productName: '',
      quantity: 1.0,
      rate: 0.0,
      discount: 0.0,
      taxPercent: 0.0,
    );
  }

  void _addLineItem() {
    setState(() {
      _lineItems.add(_createNewLineItem());
    });
  }

  void _removeLineItem(int index) {
    if (_lineItems.length > 1) {
      setState(() {
        _lineItems.removeAt(index);
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('At least one line item is required')),
      );
    }
  }

  double _calculateSubtotal() {
    return _lineItems.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  double _calculateTotalTax() {
    return _lineItems.fold(0.0, (sum, item) => sum + item.taxAmount);
  }

  double _calculateGrandTotal() {
    return _lineItems.fold(0.0, (sum, item) => sum + item.itemTotal);
  }

  Future<void> _saveQuote({bool preview = false}) async {
    if (_formKey.currentState!.validate()) {
      final quote = Quote(
        id: _quoteId,
        clientInfo: ClientInfo(
          name: _clientNameController.text,
          address: _clientAddressController.text,
          reference: _clientReferenceController.text,
        ),
        lineItems: _lineItems,
        status: _status,
        createdAt: _createdAt,
        updatedAt: DateTime.now(),
        isTaxInclusive: _isTaxInclusive,
      );

      await _storageService.saveQuote(quote);

      if (!mounted) return;

      if (preview) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuotePreviewScreen(quote: quote),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Quote saved successfully')),
        );
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingQuote != null ? 'Edit Quote' : 'New Quote'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            tooltip: 'Save',
            onPressed: () => _saveQuote(),
          ),
          IconButton(
            icon: const Icon(Icons.preview),
            tooltip: 'Preview',
            onPressed: () => _saveQuote(preview: true),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWideScreen = constraints.maxWidth > 800;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildClientInfoSection(isWideScreen),
                  const SizedBox(height: 24),
                  _buildLineItemsSection(),
                  const SizedBox(height: 24),
                  _buildTotalsSection(),
                  const SizedBox(height: 24),
                  _buildOptionsSection(),
                  const SizedBox(height: 24),
                  _buildActionButtons(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildClientInfoSection(bool isWideScreen) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Client Information',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (isWideScreen)
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _clientNameController,
                      label: 'Client Name',
                      icon: Icons.person,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter client name';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _clientReferenceController,
                      label: 'Reference/PO Number',
                      icon: Icons.tag,
                    ),
                  ),
                ],
              )
            else
              Column(
                children: [
                  _buildTextField(
                    controller: _clientNameController,
                    label: 'Client Name',
                    icon: Icons.person,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter client name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildTextField(
                    controller: _clientReferenceController,
                    label: 'Reference/PO Number',
                    icon: Icons.tag,
                  ),
                ],
              ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _clientAddressController,
              label: 'Address',
              icon: Icons.location_on,
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter address';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
      maxLines: maxLines,
      validator: validator,
    );
  }

  Widget _buildLineItemsSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Line Items',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: _addLineItem,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Item'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _lineItems.length,
              itemBuilder: (context, index) {
                return _buildLineItemCard(index);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLineItemCard(int index) {
    final item = _lineItems[index];

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Colors.grey[50],
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Item ${index + 1}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      'Total: ${CurrencyFormatter.format(item.itemTotal)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _removeLineItem(index),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: item.productName,
              decoration: const InputDecoration(
                labelText: 'Product/Service Name',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter product name';
                }
                return null;
              },
              onChanged: (value) {
                setState(() {
                  _lineItems[index] = item.copyWith(productName: value);
                });
              },
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 600) {
                  return Row(
                    children: [
                      Expanded(
                        child: _buildNumberField(
                          label: 'Quantity',
                          value: item.quantity,
                          onChanged: (value) {
                            setState(() {
                              _lineItems[index] = item.copyWith(
                                quantity: value,
                              );
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildNumberField(
                          label: 'Rate',
                          value: item.rate,
                          prefix: '\$',
                          onChanged: (value) {
                            setState(() {
                              _lineItems[index] = item.copyWith(rate: value);
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildNumberField(
                          label: 'Discount',
                          value: item.discount,
                          prefix: '\$',
                          onChanged: (value) {
                            setState(() {
                              _lineItems[index] = item.copyWith(
                                discount: value,
                              );
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildNumberField(
                          label: 'Tax %',
                          value: item.taxPercent,
                          suffix: '%',
                          onChanged: (value) {
                            setState(() {
                              _lineItems[index] = item.copyWith(
                                taxPercent: value,
                              );
                            });
                          },
                        ),
                      ),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _buildNumberField(
                              label: 'Quantity',
                              value: item.quantity,
                              onChanged: (value) {
                                setState(() {
                                  _lineItems[index] = item.copyWith(
                                    quantity: value,
                                  );
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildNumberField(
                              label: 'Rate',
                              value: item.rate,
                              prefix: '\$',
                              onChanged: (value) {
                                setState(() {
                                  _lineItems[index] = item.copyWith(
                                    rate: value,
                                  );
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildNumberField(
                              label: 'Discount',
                              value: item.discount,
                              prefix: '\$',
                              onChanged: (value) {
                                setState(() {
                                  _lineItems[index] = item.copyWith(
                                    discount: value,
                                  );
                                });
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildNumberField(
                              label: 'Tax %',
                              value: item.taxPercent,
                              suffix: '%',
                              onChanged: (value) {
                                setState(() {
                                  _lineItems[index] = item.copyWith(
                                    taxPercent: value,
                                  );
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberField({
    required String label,
    required double value,
    required Function(double) onChanged,
    String? prefix,
    String? suffix,
  }) {
    return TextFormField(
      initialValue: value.toString(),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
        prefixText: prefix,
        suffixText: suffix,
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Required';
        }
        if (double.tryParse(value) == null) {
          return 'Invalid number';
        }
        return null;
      },
      onChanged: (value) {
        final numValue = double.tryParse(value) ?? 0.0;
        onChanged(numValue);
      },
    );
  }

  Widget _buildTotalsSection() {
    final subtotal = _calculateSubtotal();
    final totalTax = _calculateTotalTax();
    final grandTotal = _calculateGrandTotal();

    return Card(
      elevation: 2,
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTotalRow('Subtotal:', subtotal),
            const Divider(),
            _buildTotalRow('Total Tax:', totalTax),
            const Divider(thickness: 2),
            _buildTotalRow('Grand Total:', grandTotal, isGrandTotal: true),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalRow(
    String label,
    double amount, {
    bool isGrandTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isGrandTotal ? 20 : 16,
              fontWeight: isGrandTotal ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          Text(
            CurrencyFormatter.format(amount),
            style: TextStyle(
              fontSize: isGrandTotal ? 20 : 16,
              fontWeight: isGrandTotal ? FontWeight.bold : FontWeight.w500,
              color: isGrandTotal
                  ? Theme.of(context).colorScheme.primary
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsSection() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Options',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Tax Inclusive Mode'),
              subtitle: const Text('Enable if prices already include tax'),
              value: _isTaxInclusive,
              onChanged: (value) {
                setState(() {
                  _isTaxInclusive = value;
                });
              },
            ),
            const Divider(),
            ListTile(
              title: const Text('Quote Status'),
              trailing: DropdownButton<QuoteStatus>(
                value: _status,
                items: QuoteStatus.values.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status.displayName),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _status = value;
                    });
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _saveQuote(),
            icon: const Icon(Icons.save),
            label: const Text('Save Quote'),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _saveQuote(preview: true),
            icon: const Icon(Icons.preview),
            label: const Text('Preview'),
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        ),
      ],
    );
  }
}
