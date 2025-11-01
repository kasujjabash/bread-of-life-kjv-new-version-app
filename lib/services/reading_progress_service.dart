import 'package:shared_preferences/shared_preferences.dart';

class ReadingProgressService {
  static const String _readVersesKey = 'read_verses';
  static const String _readChaptersKey = 'read_chapters';
  static const String _readBooksKey = 'read_books';
  static const String _totalReadingTimeKey = 'total_reading_time';
  static const String _lastReadDateKey = 'last_read_date';

  // Total Bible statistics
  static const int totalVerses = 31102;
  static const int totalChapters = 1189;
  static const int totalBooks = 66;

  /// Mark a verse as read
  static Future<void> markVerseAsRead(String verseId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> readVerses = prefs.getStringList(_readVersesKey) ?? [];

    if (!readVerses.contains(verseId)) {
      readVerses.add(verseId);
      await prefs.setStringList(_readVersesKey, readVerses);
    }
  }

  /// Mark a chapter as read when user has read most verses
  static Future<void> markChapterAsRead(String chapterId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> readChapters = prefs.getStringList(_readChaptersKey) ?? [];

    if (!readChapters.contains(chapterId)) {
      readChapters.add(chapterId);
      await prefs.setStringList(_readChaptersKey, readChapters);
    }
  }

  /// Mark a book as read when user has read most chapters
  static Future<void> markBookAsRead(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> readBooks = prefs.getStringList(_readBooksKey) ?? [];

    if (!readBooks.contains(bookId)) {
      readBooks.add(bookId);
      await prefs.setStringList(_readBooksKey, readBooks);
    }
  }

  /// Add reading time in minutes
  static Future<void> addReadingTime(int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    int currentTime = prefs.getInt(_totalReadingTimeKey) ?? 0;
    await prefs.setInt(_totalReadingTimeKey, currentTime + minutes);

    // Update last read date
    await prefs.setString(_lastReadDateKey, DateTime.now().toIso8601String());
  }

  /// Get reading statistics
  static Future<Map<String, dynamic>> getReadingStats() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> readVerses = prefs.getStringList(_readVersesKey) ?? [];
    List<String> readChapters = prefs.getStringList(_readChaptersKey) ?? [];
    List<String> readBooks = prefs.getStringList(_readBooksKey) ?? [];
    int totalTime = prefs.getInt(_totalReadingTimeKey) ?? 0;
    String? lastReadDate = prefs.getString(_lastReadDateKey);

    double verseProgress = (readVerses.length / totalVerses) * 100;
    double chapterProgress = (readChapters.length / totalChapters) * 100;
    double bookProgress = (readBooks.length / totalBooks) * 100;

    return {
      'versesRead': readVerses.length,
      'totalVerses': totalVerses,
      'verseProgress': verseProgress,
      'chaptersRead': readChapters.length,
      'totalChapters': totalChapters,
      'chapterProgress': chapterProgress,
      'booksRead': readBooks.length,
      'totalBooks': totalBooks,
      'bookProgress': bookProgress,
      'totalReadingTimeMinutes': totalTime,
      'totalReadingTimeHours': (totalTime / 60).toStringAsFixed(1),
      'lastReadDate': lastReadDate,
      'readingStreak': await _calculateReadingStreak(),
    };
  }

  /// Calculate current reading streak
  static Future<int> _calculateReadingStreak() async {
    final prefs = await SharedPreferences.getInstance();
    String? lastReadDate = prefs.getString(_lastReadDateKey);

    if (lastReadDate == null) return 0;

    DateTime lastRead = DateTime.parse(lastReadDate);
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime lastReadDay =
        DateTime(lastRead.year, lastRead.month, lastRead.day);

    int daysDifference = today.difference(lastReadDay).inDays;

    // If last read was today or yesterday, continue streak
    if (daysDifference <= 1) {
      List<String> streakDates = prefs.getStringList('streak_dates') ?? [];
      return streakDates.length;
    }

    // Streak broken, reset
    await prefs.remove('streak_dates');
    return 0;
  }

  /// Update daily streak
  static Future<void> updateDailyStreak() async {
    final prefs = await SharedPreferences.getInstance();
    DateTime now = DateTime.now();
    String todayKey = '${now.year}-${now.month}-${now.day}';

    List<String> streakDates = prefs.getStringList('streak_dates') ?? [];

    if (!streakDates.contains(todayKey)) {
      streakDates.add(todayKey);
      await prefs.setStringList('streak_dates', streakDates);
    }
  }

  /// Get achievement level based on progress
  static String getAchievementLevel(double bookProgress) {
    if (bookProgress >= 100) return 'Bible Master 📚';
    if (bookProgress >= 75) return 'Devoted Reader 🌟';
    if (bookProgress >= 50) return 'Growing Faith 🌱';
    if (bookProgress >= 25) return 'Seeking Truth 🔍';
    if (bookProgress >= 10) return 'New Believer 👶';
    return 'Starting Journey 🚶';
  }

  /// Check if a verse has been read
  static Future<bool> hasReadVerse(String verseId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> readVerses = prefs.getStringList(_readVersesKey) ?? [];
    return readVerses.contains(verseId);
  }

  /// Check if a chapter has been read
  static Future<bool> hasReadChapter(String chapterId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> readChapters = prefs.getStringList(_readChaptersKey) ?? [];
    return readChapters.contains(chapterId);
  }

  /// Check if a book has been read
  static Future<bool> hasReadBook(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> readBooks = prefs.getStringList(_readBooksKey) ?? [];
    return readBooks.contains(bookId);
  }

  /// Get all read chapters
  static Future<List<String>> getReadChapters() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_readChaptersKey) ?? [];
  }

  /// Get all read verses
  static Future<List<String>> getReadVerses() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_readVersesKey) ?? [];
  }

  /// Get reading progress for a specific book
  static Future<Map<String, dynamic>> getBookProgress(String bookName) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> readChapters = prefs.getStringList(_readChaptersKey) ?? [];
    
    // Count chapters read for this book
    int chaptersRead = 0;
    for (String chapterId in readChapters) {
      if (chapterId.startsWith(bookName)) {
        chaptersRead++;
      }
    }
    
    return {
      'bookName': bookName,
      'chaptersRead': chaptersRead,
      'isCompleted': chaptersRead > 0, // Simplified for now
    };
  }
}
