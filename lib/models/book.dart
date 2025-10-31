import 'package:kjv/models/chapter.dart';

class Book {
  final String title;
  final List<Chapter> chapters;
  final String testament; // 'Old' or 'New'

  Book({
    required this.title,
    required this.chapters,
    required this.testament,
  });
}
