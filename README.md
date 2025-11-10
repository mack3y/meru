# Product Quote Builder

A comprehensive Flutter application for creating, managing, and previewing professional product quotations.

## Features

### ✅ Core Requirements Implemented

1. **Quote Form UI**
   - Client information input (name, address, reference)
   - Dynamic line items with:
     - Product/Service name
     - Quantity
     - Rate (price per unit)
     - Discount (optional)
     - Tax percentage
   - Add/Remove line items dynamically

2. **Auto Calculations**
   - Per-item total: `((rate - discount) * quantity) + tax`
   - Quote subtotal (sum of all items before tax)
   - Total tax amount
   - Grand total

3. **Responsive Layout**
   - Adapts to small and large screens
   - Professional spacing and grouping
   - Mobile-first design with tablet/desktop optimizations

4. **Preview Section**
   - Clean, professional layout
   - Print-ready design
   - Comprehensive quote details display

### 🎁 Bonus Features

- **Tax Mode Toggle**: Switch between tax-inclusive and tax-exclusive calculations
- **Currency Formatting**: Professional USD currency display with proper formatting
- **Local Storage**: Save and retrieve quotes using SharedPreferences
- **Quote Status Tracking**: Track quotes through their lifecycle:
  - Draft
  - Sent
  - Accepted
  - Rejected
- **Quote List**: View all saved quotes with filtering by status
- **Edit Quotes**: Modify existing quotes
- **Delete Quotes**: Remove quotes with confirmation
- **Real-time Updates**: All calculations update as you type

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── client_info.dart              # Client information model
│   ├── line_item.dart                # Line item model with calculations
│   ├── quote.dart                    # Quote model with totals
│   └── quote_status.dart             # Status enum
├── screens/
│   ├── quote_form_screen.dart        # Create/Edit quote form
│   ├── quote_list_screen.dart        # List all quotes
│   └── quote_preview_screen.dart     # Professional quote preview
├── services/
│   └── quote_storage_service.dart    # Local storage service
└── utils/
    └── formatters.dart               # Currency and date formatting
```

## Installation & Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/mack3y/meru
   cd meru
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## How to Use

### Creating a Quote

1. Launch the app to see the Quote List screen
2. Tap the "New Quote" floating action button
3. Fill in client information:
   - Client Name (required)
   - Address (required)
   - Reference/PO Number (optional)
4. Add line items:
   - Enter product/service name
   - Set quantity, rate, discount, and tax percentage
   - Tap "Add Item" to add more line items
   - Tap the delete icon to remove unwanted items
5. Configure options:
   - Toggle "Tax Inclusive Mode" if prices already include tax
   - Set the quote status (Draft by default)
6. Save or preview:
   - Tap "Save Quote" to save and return to the list
   - Tap "Preview" to see the professional preview

### Managing Quotes

- **View All Quotes**: The home screen shows all saved quotes
- **Filter by Status**: Use the filter icon in the app bar
- **Edit Quote**: Tap "Edit" on any quote card
- **Delete Quote**: Tap "Delete" with confirmation
- **View Preview**: Tap on any quote card to see the preview

### Quote Preview & Status

- View professional, print-ready quote layout
- Update quote status using the menu:
  - "Send Quote" to mark as sent
  - Mark as Accepted/Rejected
  - Revert to Draft
- All changes are automatically saved

## Technical Implementation

### Calculations

The app uses precise calculation logic:

```dart
// Per-item calculation
subtotal = (rate - discount) * quantity
taxAmount = subtotal * (taxPercent / 100)
itemTotal = subtotal + taxAmount

// Quote totals
quoteSubtotal = sum of all item subtotals
quoteTotalTax = sum of all tax amounts
grandTotal = sum of all item totals
```

### Data Models

- **Quote**: Contains client info, line items, status, and timestamps
- **LineItem**: Individual product/service with calculations
- **ClientInfo**: Customer details
- **QuoteStatus**: Enum for tracking quote lifecycle

### Storage

Uses `shared_preferences` for persistent local storage:
- Quotes saved as JSON
- Automatic serialization/deserialization
- Support for create, read, update, delete operations

## Screenshots

### 1. Quote List Screen
*Shows all saved quotes with status badges, totals, and filter options*

### 2. Quote Form Screen
*Comprehensive form with client info, dynamic line items, and real-time calculations*

### 3. Quote Preview Screen
*Professional, print-ready layout with detailed breakdown*

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  intl: ^0.19.0              # Currency formatting
  shared_preferences: ^2.2.3  # Local storage
  uuid: ^4.4.0                # Unique IDs
```

## Code Quality

- Clean architecture with separation of concerns
- Proper state management using StatefulWidget
- Responsive design with LayoutBuilder
- Form validation for required fields
- Error handling for edge cases
- Consistent naming conventions
- Well-documented code

## Future Enhancements

Potential features for future versions:
- PDF export functionality
- Email integration for sending quotes
- Multiple currency support
- Custom tax rates per region
- Quote templates
- Cloud synchronization
- Customer database
- Quote analytics and reporting

## License

This project is created as a demonstration of Flutter capabilities for B2B quotation management.

## Author

Built with Flutter ❤️

