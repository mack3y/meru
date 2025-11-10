import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';

class QuoteStorageService {
  static const String _quotesKey = 'quotes';

  /// Save a quote to local storage
  Future<void> saveQuote(Quote quote) async {
    final prefs = await SharedPreferences.getInstance();
    final quotes = await getAllQuotes();

    // Update existing or add new
    final index = quotes.indexWhere((q) => q.id == quote.id);
    if (index != -1) {
      quotes[index] = quote;
    } else {
      quotes.add(quote);
    }

    // Save to storage
    final quotesJson = quotes.map((q) => q.toJson()).toList();
    await prefs.setString(_quotesKey, jsonEncode(quotesJson));
  }

  /// Get all quotes from local storage
  Future<List<Quote>> getAllQuotes() async {
    final prefs = await SharedPreferences.getInstance();
    final quotesString = prefs.getString(_quotesKey);

    if (quotesString == null || quotesString.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> quotesJson = jsonDecode(quotesString);
      return quotesJson.map((json) => Quote.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  /// Get a single quote by ID
  Future<Quote?> getQuote(String id) async {
    final quotes = await getAllQuotes();
    try {
      return quotes.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Delete a quote
  Future<void> deleteQuote(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final quotes = await getAllQuotes();
    quotes.removeWhere((q) => q.id == id);

    final quotesJson = quotes.map((q) => q.toJson()).toList();
    await prefs.setString(_quotesKey, jsonEncode(quotesJson));
  }

  /// Clear all quotes
  Future<void> clearAllQuotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_quotesKey);
  }
}
