import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class DailyVerseService {
  static const String _lastVisitKey = 'last_visit_date';
  static const String _streakCountKey = 'reading_streak_count';
  static const String _totalDaysKey = 'total_reading_days';
  
  // Daily verses collection
  static final List<Map<String, String>> dailyVerses = [
    {
      'verse': 'For I know the plans I have for you, declares the Lord, plans to prosper you and not to harm you, to give you hope and a future.',
      'reference': 'Jeremiah 29:11'
    },
    {
      'verse': 'I can do all this through him who gives me strength.',
      'reference': 'Philippians 4:13'
    },
    {
      'verse': 'Trust in the Lord with all your heart and lean not on your own understanding.',
      'reference': 'Proverbs 3:5'
    },
    {
      'verse': 'The Lord your God is with you, the Mighty Warrior who saves. He will take great delight in you; in his love he will no longer rebuke you, but will rejoice over you with singing.',
      'reference': 'Zephaniah 3:17'
    },
    {
      'verse': 'And we know that in all things God works for the good of those who love him, who have been called according to his purpose.',
      'reference': 'Romans 8:28'
    },
    {
      'verse': 'Be strong and courageous. Do not be afraid; do not be discouraged, for the Lord your God will be with you wherever you go.',
      'reference': 'Joshua 1:9'
    },
    {
      'verse': 'The Lord is my shepherd, I lack nothing.',
      'reference': 'Psalm 23:1'
    },
    {
      'verse': 'But those who hope in the Lord will renew their strength. They will soar on wings like eagles; they will run and not grow weary, they will walk and not be faint.',
      'reference': 'Isaiah 40:31'
    },
    {
      'verse': 'Cast all your anxiety on him because he cares for you.',
      'reference': '1 Peter 5:7'
    },
    {
      'verse': 'The Lord bless you and keep you; the Lord make his face shine on you and be gracious to you.',
      'reference': 'Numbers 6:24-25'
    }
  ];

  // Get today's verse based on day of year
  static Map<String, String> getTodaysVerse() {
    final dayOfYear = DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
    final index = dayOfYear % dailyVerses.length;
    return dailyVerses[index];
  }

  // Update reading streak
  static Future<Map<String, int>> updateReadingStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();
    final todayString = '${today.year}-${today.month}-${today.day}';
    
    final lastVisit = prefs.getString(_lastVisitKey);
    int currentStreak = prefs.getInt(_streakCountKey) ?? 0;
    int totalDays = prefs.getInt(_totalDaysKey) ?? 0;

    if (lastVisit == null) {
      // First time user
      currentStreak = 1;
      totalDays = 1;
    } else if (lastVisit != todayString) {
      // Check if yesterday
      final lastVisitDate = DateTime.tryParse(lastVisit.replaceAll('-', ''));
      final yesterday = today.subtract(const Duration(days: 1));
      final yesterdayString = '${yesterday.year}-${yesterday.month}-${yesterday.day}';
      
      if (lastVisit == yesterdayString) {
        // Continuing streak
        currentStreak++;
      } else {
        // Streak broken, start new
        currentStreak = 1;
      }
      totalDays++;
    }

    // Save updated values
    await prefs.setString(_lastVisitKey, todayString);
    await prefs.setInt(_streakCountKey, currentStreak);
    await prefs.setInt(_totalDaysKey, totalDays);

    return {
      'streak': currentStreak,
      'totalDays': totalDays,
    };
  }

  // Get current streak info
  static Future<Map<String, int>> getStreakInfo() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'streak': prefs.getInt(_streakCountKey) ?? 0,
      'totalDays': prefs.getInt(_totalDaysKey) ?? 0,
    };
  }

  // Get achievement for streak
  static String getStreakAchievement(int streak) {
    if (streak >= 365) return '🏆 Bible Scholar - 1 Year!';
    if (streak >= 100) return '📚 Devoted Reader - 100 Days!';
    if (streak >= 30) return '⭐ Faithful - 30 Days!';
    if (streak >= 7) return '🔥 Weekly Warrior - 7 Days!';
    if (streak >= 3) return '💪 Getting Started - 3 Days!';
    return '🌱 New Journey - Day $streak';
  }
}