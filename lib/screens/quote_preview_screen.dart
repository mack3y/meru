import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../models/quote_status.dart';
import '../utils/formatters.dart';
import '../services/quote_storage_service.dart';

class QuotePreviewScreen extends StatefulWidget {
  final Quote quote;

  const QuotePreviewScreen({super.key, required this.quote});

  @override
  State<QuotePreviewScreen> createState() => _QuotePreviewScreenState();
}

class _QuotePreviewScreenState extends State<QuotePreviewScreen> {
  final _storageService = QuoteStorageService();
  late Quote _quote;

  @override
  void initState() {
    super.initState();
    _quote = widget.quote;
  }

  Future<void> _updateQuoteStatus(QuoteStatus newStatus) async {
    final updatedQuote = _quote.copyWith(
      status: newStatus,
      updatedAt: DateTime.now(),
    );

    await _storageService.saveQuote(updatedQuote);

    setState(() {
      _quote = updatedQuote;
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Quote marked as ${newStatus.displayName}')),
    );
  }

  void _showSendDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Send Quote'),
        content: const Text(
          'In a real application, this would send the quote via email or another messaging system.\n\n'
          'For this demo, we\'ll mark the quote as "Sent".',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _updateQuoteStatus(QuoteStatus.sent);
            },
            child: const Text('Mark as Sent'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quote Preview'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              switch (value) {
                case 'send':
                  _showSendDialog();
                  break;
                case 'accept':
                  _updateQuoteStatus(QuoteStatus.accepted);
                  break;
                case 'reject':
                  _updateQuoteStatus(QuoteStatus.rejected);
                  break;
                case 'draft':
                  _updateQuoteStatus(QuoteStatus.draft);
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'send',
                child: Row(
                  children: [
                    Icon(Icons.send),
                    SizedBox(width: 8),
                    Text('Send Quote'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'accept',
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Mark as Accepted'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'reject',
                child: Row(
                  children: [
                    Icon(Icons.cancel, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Mark as Rejected'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'draft',
                child: Row(
                  children: [
                    Icon(Icons.edit),
                    SizedBox(width: 8),
                    Text('Mark as Draft'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const Divider(height: 40, thickness: 2),
                  _buildClientInfo(),
                  const SizedBox(height: 32),
                  _buildQuoteDetails(),
                  const SizedBox(height: 32),
                  _buildLineItemsTable(),
                  const SizedBox(height: 32),
                  _buildTotals(),
                  const SizedBox(height: 32),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'QUOTATION',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Quote #${_quote.id.substring(0, 8).toUpperCase()}',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),
            _buildStatusBadge(),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusBadge() {
    Color backgroundColor;
    Color textColor;

    switch (_quote.status) {
      case QuoteStatus.draft:
        backgroundColor = Colors.grey[300]!;
        textColor = Colors.grey[800]!;
        break;
      case QuoteStatus.sent:
        backgroundColor = Colors.blue[100]!;
        textColor = Colors.blue[900]!;
        break;
      case QuoteStatus.accepted:
        backgroundColor = Colors.green[100]!;
        textColor = Colors.green[900]!;
        break;
      case QuoteStatus.rejected:
        backgroundColor = Colors.red[100]!;
        textColor = Colors.red[900]!;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _quote.status.displayName.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildClientInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bill To:',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _quote.clientInfo.name,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          _quote.clientInfo.address,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        ),
        if (_quote.clientInfo.reference.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            'Reference: ${_quote.clientInfo.reference}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildQuoteDetails() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildDetailItem(
          'Date Issued',
          DateFormatter.formatDate(_quote.createdAt),
        ),
        _buildDetailItem(
          'Last Updated',
          DateFormatter.formatDate(_quote.updatedAt),
        ),
        _buildDetailItem(
          'Tax Mode',
          _quote.isTaxInclusive ? 'Inclusive' : 'Exclusive',
        ),
      ],
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildLineItemsTable() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Items',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Table(
          border: TableBorder.all(color: Colors.grey[300]!),
          columnWidths: const {
            0: FlexColumnWidth(3),
            1: FlexColumnWidth(1),
            2: FlexColumnWidth(1.5),
            3: FlexColumnWidth(1.5),
            4: FlexColumnWidth(1),
            5: FlexColumnWidth(1.5),
          },
          children: [
            _buildTableHeader(),
            ..._quote.lineItems.map((item) => _buildTableRow(item)),
          ],
        ),
      ],
    );
  }

  TableRow _buildTableHeader() {
    return TableRow(
      decoration: BoxDecoration(color: Colors.grey[200]),
      children: [
        _buildTableCell('Product/Service', isHeader: true),
        _buildTableCell('Qty', isHeader: true),
        _buildTableCell('Rate', isHeader: true),
        _buildTableCell('Discount', isHeader: true),
        _buildTableCell('Tax %', isHeader: true),
        _buildTableCell('Total', isHeader: true),
      ],
    );
  }

  TableRow _buildTableRow(item) {
    return TableRow(
      children: [
        _buildTableCell(item.productName),
        _buildTableCell(item.quantity.toStringAsFixed(0)),
        _buildTableCell(CurrencyFormatter.format(item.rate)),
        _buildTableCell(CurrencyFormatter.format(item.discount)),
        _buildTableCell('${item.taxPercent.toStringAsFixed(1)}%'),
        _buildTableCell(CurrencyFormatter.format(item.itemTotal), isBold: true),
      ],
    );
  }

  Widget _buildTableCell(
    String text, {
    bool isHeader = false,
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: isHeader || isBold ? FontWeight.bold : FontWeight.normal,
          fontSize: isHeader ? 12 : 14,
        ),
      ),
    );
  }

  Widget _buildTotals() {
    return Column(
      children: [
        const Divider(),
        _buildTotalRow('Subtotal', _quote.subtotal),
        const SizedBox(height: 8),
        _buildTotalRow('Total Tax', _quote.totalTax),
        const SizedBox(height: 8),
        const Divider(thickness: 2),
        const SizedBox(height: 8),
        _buildTotalRow('Grand Total', _quote.grandTotal, isGrandTotal: true),
      ],
    );
  }

  Widget _buildTotalRow(
    String label,
    double amount, {
    bool isGrandTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
              fontSize: isGrandTotal ? 24 : 16,
              fontWeight: FontWeight.bold,
              color: isGrandTotal
                  ? Theme.of(context).colorScheme.primary
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Terms & Conditions',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            '• Payment is due within 30 days of invoice date\n'
            '• Prices are valid for 30 days from quote date\n'
            '• All amounts are in USD',
            style: TextStyle(fontSize: 12, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}
