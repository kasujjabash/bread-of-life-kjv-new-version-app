import 'package:shared_preferences/shared_preferences.dart';

class HighlightService {
  static const String _highlightKey = 'highlighted_verses';

  /// Save a verse reference as highlighted
  static Future<void> saveHighlight(String reference) async {
    final prefs = await SharedPreferences.getInstance();
    final highlights = prefs.getStringList(_highlightKey) ?? [];
    if (!highlights.contains(reference)) {
      highlights.add(reference);
      await prefs.setStringList(_highlightKey, highlights);
    }
  }

  /// Remove a verse reference from highlights
  static Future<void> removeHighlight(String reference) async {
    final prefs = await SharedPreferences.getInstance();
    final highlights = prefs.getStringList(_highlightKey) ?? [];
    highlights.remove(reference);
    await prefs.setStringList(_highlightKey, highlights);
  }

  /// Get all highlighted verse references
  static Future<List<String>> getHighlights() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_highlightKey) ?? [];
  }

  /// Check if a verse is highlighted
  static Future<bool> isHighlighted(String reference) async {
    final highlights = await getHighlights();
    return highlights.contains(reference);
  }
}
