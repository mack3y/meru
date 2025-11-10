enum QuoteStatus {
  draft,
  sent,
  accepted,
  rejected;

  String get displayName {
    switch (this) {
      case QuoteStatus.draft:
        return 'Draft';
      case QuoteStatus.sent:
        return 'Sent';
      case QuoteStatus.accepted:
        return 'Accepted';
      case QuoteStatus.rejected:
        return 'Rejected';
    }
  }

  static QuoteStatus fromString(String value) {
    return QuoteStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => QuoteStatus.draft,
    );
  }
}
