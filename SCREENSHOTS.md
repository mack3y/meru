# Screenshots Guide

This document describes the key screens and features of the Product Quote Builder application.

## 1. Quote List Screen (Home)

**Location**: Main entry point of the app

**Features Shown**:
- **Empty State**: When no quotes exist, shows a friendly message with an icon
- **Quote Cards**: Each card displays:
  - Client name prominently at the top
  - Quote ID (shortened UUID)
  - Status badge (color-coded: Draft=grey, Sent=blue, Accepted=green, Rejected=red)
  - Last updated date
  - Number of line items
  - Grand total in large, bold text
  - Edit and Delete action buttons
- **Filter Button**: Top-right corner to filter by status
- **New Quote FAB**: Floating action button at bottom-right
- **Pull-to-refresh**: Swipe down to refresh the list

**Screenshot Checklist**:
- [ ] List view with multiple quotes showing different statuses
- [ ] At least one quote showing all information clearly
- [ ] Filter indicator if active
- [ ] New Quote button visible

---

## 2. Quote Form Screen (Create/Edit)

**Location**: Accessed via "New Quote" button or "Edit" on an existing quote

**Features Shown**:

### Header
- Title: "New Quote" or "Edit Quote"
- Save icon button (top-right)
- Preview icon button (top-right)

### Client Information Section (Card)
- Client Name field with person icon
- Address field (multi-line) with location icon
- Reference/PO Number field with tag icon
- Responsive layout: side-by-side on tablets/desktop, stacked on mobile

### Line Items Section (Card)
- "Line Items" header with count
- "Add Item" button on the right
- Each line item card shows:
  - Item number (e.g., "Item 1")
  - Product/Service name input
  - Quantity, Rate, Discount, and Tax % fields
  - Real-time calculated total for that item
  - Delete button (red icon)
- Responsive grid: 4 columns on wide screens, 2x2 on narrow screens
- Light grey background for each item card

### Totals Section (Blue card)
- Subtotal row
- Total Tax row
- Divider
- **Grand Total** in large, bold text with primary color

### Options Section (Card)
- Tax Inclusive Mode toggle switch with description
- Quote Status dropdown (Draft, Sent, Accepted, Rejected)

### Action Buttons
- "Save Quote" button (filled, with icon)
- "Preview" button (outlined, with icon)

**Screenshot Checklist**:
- [ ] Form filled with sample data:
  - Client: "Acme Corporation"
  - Address: "123 Business St, Suite 100, New York, NY 10001"
  - Reference: "PO-2024-001"
- [ ] At least 3 line items with different products:
  - Item 1: "Web Development Services", Qty: 40, Rate: $150, Discount: $10, Tax: 10%
  - Item 2: "Hosting & Maintenance", Qty: 12, Rate: $200, Discount: $0, Tax: 10%
  - Item 3: "SSL Certificate", Qty: 1, Rate: $99, Discount: $0, Tax: 8%
- [ ] Calculated totals visible
- [ ] All sections clearly visible (may need multiple screenshots if screen is small)

---

## 3. Quote Preview Screen (Professional Layout)

**Location**: Accessed via "Preview" button from form or tapping a quote card

**Features Shown**:

### Header Section
- "QUOTATION" title (large, bold, spaced letters)
- Quote ID number
- Status badge (color-coded and rounded)
- Menu button (three dots) for actions

### Client Information
- "Bill To:" label
- Client name (large, bold)
- Address (grey text)
- Reference number (italic, grey)

### Quote Details Bar
- Date Issued
- Last Updated
- Tax Mode (Inclusive/Exclusive)

### Items Table
- Professional table with borders
- Columns: Product/Service, Qty, Rate, Discount, Tax %, Total
- Header row with grey background
- Each item row with calculated values
- Currency formatted properly

### Totals Section
- Subtotal
- Total Tax
- Thick divider
- **Grand Total** in large text with primary color

### Footer Section
- Grey background box
- "Terms & Conditions" heading
- Sample terms (payment due, validity period, currency)

### Actions Menu
- Send Quote
- Mark as Accepted
- Mark as Rejected
- Mark as Draft

**Screenshot Checklist**:
- [ ] Full preview showing professional layout
- [ ] Same data as form screenshot for consistency
- [ ] All sections clearly visible in a clean, print-ready format
- [ ] Status badge visible at top
- [ ] Proper formatting of currency and dates

---

## 4. Additional Features (Optional Screenshots)

### Filter Active State
- Blue banner showing "Filtered by: [Status]"
- "Clear" button to remove filter
- Only quotes matching filter shown

### Delete Confirmation Dialog
- Title: "Delete Quote"
- Message asking for confirmation
- Cancel and Delete buttons

### Send Quote Dialog
- Title: "Send Quote"
- Description explaining demo behavior
- Cancel and "Mark as Sent" buttons

### Empty State with Filter
- Icon and message showing no quotes match filter
- Suggestion to change filter

---

## Sample Data for Consistent Screenshots

Use this data to create professional-looking screenshots:

### Quote 1 (Draft)
- **Client**: Acme Corporation
- **Address**: 123 Business St, Suite 100, New York, NY 10001
- **Reference**: PO-2024-001
- **Items**:
  1. Web Development Services - Qty: 40, Rate: $150, Discount: $10, Tax: 10% = $6,160
  2. Hosting & Maintenance - Qty: 12, Rate: $200, Discount: $0, Tax: 10% = $2,640
  3. SSL Certificate - Qty: 1, Rate: $99, Discount: $0, Tax: 8% = $106.92
- **Grand Total**: $8,906.92

### Quote 2 (Sent)
- **Client**: Tech Solutions Inc
- **Address**: 456 Innovation Drive, San Francisco, CA 94105
- **Reference**: INV-2024-045
- **Items**:
  1. Mobile App Development - Qty: 160, Rate: $175, Discount: $0, Tax: 8.5% = $30,376
  2. UI/UX Design - Qty: 80, Rate: $125, Discount: $500, Tax: 8.5% = $10,285
- **Grand Total**: $40,661

### Quote 3 (Accepted)
- **Client**: Global Enterprises LLC
- **Address**: 789 Commerce Blvd, Chicago, IL 60611
- **Reference**: Q-2024-789
- **Items**:
  1. Consulting Services - Qty: 20, Rate: $250, Discount: $0, Tax: 10% = $5,500
- **Grand Total**: $5,500

---

## Photography Tips

1. **Use consistent device**: Take all screenshots from the same device/emulator
2. **Clean data**: Use realistic but professional sample data
3. **Good contrast**: Ensure text is readable
4. **Full context**: Show enough of the screen to understand the feature
5. **Multiple views**: For responsive design, consider showing both mobile and tablet views
6. **Action states**: Show interactive elements (buttons, dialogs) when relevant

---

## Minimum Required Screenshots

For submission, you need at least 2 screenshots:

1. **Quote Form Screen**: Showing a filled form with multiple line items and calculated totals
2. **Quote Preview Screen**: Showing the professional preview of the same quote

**Bonus screenshots** that strengthen the submission:
3. Quote List Screen with multiple quotes
4. Filter feature in action
5. Status update dialog
6. Responsive layout comparison (mobile vs tablet)
