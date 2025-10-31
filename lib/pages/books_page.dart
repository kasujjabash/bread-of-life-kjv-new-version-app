import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kjv/models/book.dart';
import 'package:kjv/models/chapter.dart';
import 'package:kjv/providers/main_provider.dart';
import 'package:provider/provider.dart';

class BooksPage extends StatefulWidget {
  final String bookIdx;
  final int chapterIdx;

  const BooksPage({super.key, required this.bookIdx, required this.chapterIdx});

  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage> {
  String searchQuery = '';
  String selectedTestament = 'All';
  bool _isSelecting = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, mainProvider, child) {
        List<Book> books = mainProvider.books;
        List<Book> filteredBooks = _getFilteredBooks(books);

        return Scaffold(
          appBar: AppBar(
            elevation: 0,
            centerTitle: true,
            title: const Text('Bible Books'),
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
          ),
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: Column(
            children: [
              // Search and Filter Section
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Search Bar
                    TextField(
                      onChanged: (value) => setState(() => searchQuery = value),
                      decoration: InputDecoration(
                        hintText: 'Search books...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        filled: true,
                        fillColor: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.05),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Testament Filter
                    Row(
                      children: [
                        _buildTestamentChip('All'),
                        const SizedBox(width: 12),
                        _buildTestamentChip('Old'),
                        const SizedBox(width: 12),
                        _buildTestamentChip('New'),
                      ],
                    ),
                  ],
                ),
              ),
              // Books List
              Expanded(
                child: filteredBooks.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredBooks.length,
                        itemBuilder: (context, index) {
                          Book book = filteredBooks[index];
                          bool isCurrentBook = book.title == widget.bookIdx;

                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              gradient: isCurrentBook
                                  ? LinearGradient(
                                      colors: [
                                        Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withOpacity(0.1),
                                        Theme.of(context)
                                            .colorScheme
                                            .primary
                                            .withOpacity(0.05),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    )
                                  : null,
                              color: isCurrentBook
                                  ? null
                                  : Theme.of(context).colorScheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isCurrentBook
                                    ? Theme.of(context)
                                        .colorScheme
                                        .primary
                                        .withOpacity(0.3)
                                    : Theme.of(context)
                                        .colorScheme
                                        .outlineVariant
                                        .withOpacity(0.5),
                                width: isCurrentBook ? 2 : 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .shadow
                                      .withOpacity(0.08),
                                  offset: const Offset(0, 4),
                                  blurRadius: 12,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: ExpansionTile(
                              tilePadding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 8),
                              childrenPadding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                              leading: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      book.testament == 'Old'
                                          ? Colors.amber
                                          : Colors.blue,
                                      book.testament == 'Old'
                                          ? Colors.orange
                                          : Colors.indigo,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  book.testament == 'Old'
                                      ? Icons.auto_stories
                                      : Icons.menu_book,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              title: Text(
                                book.title,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: isCurrentBook
                                      ? FontWeight.bold
                                      : FontWeight.w600,
                                  color: isCurrentBook
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context).colorScheme.onSurface,
                                ),
                              ),
                              subtitle: Text(
                                '${book.testament} Testament • ${book.chapters.length} chapters',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.6),
                                ),
                              ),
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .surfaceContainerHighest
                                        .withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 6,
                                      crossAxisSpacing: 8,
                                      mainAxisSpacing: 8,
                                      childAspectRatio: 1.2,
                                    ),
                                    itemCount: book.chapters.length,
                                    itemBuilder: (context, chapterIndex) {
                                      Chapter chapter =
                                          book.chapters[chapterIndex];
                                      bool isCurrentChapter = book.title ==
                                              widget.bookIdx &&
                                          chapter.title == widget.chapterIdx;

                                      return GestureDetector(
                                        onTap: _isSelecting
                                            ? null
                                            : () async {
                                                if (_isSelecting) return;
                                                _isSelecting = true;

                                                try {
                                                  int idx = mainProvider.verses
                                                      .indexWhere((element) =>
                                                          element.chapter ==
                                                              chapter.title &&
                                                          element.book ==
                                                              book.title);

                                                  if (idx != -1) {
                                                    mainProvider.updateCurrentVerse(
                                                        verse: mainProvider
                                                            .verses
                                                            .firstWhere((element) =>
                                                                element.chapter ==
                                                                    chapter
                                                                        .title &&
                                                                element.book ==
                                                                    book.title));
                                                    mainProvider.scrollToIndex(
                                                        index: idx);

                                                    await Future.delayed(
                                                        const Duration(
                                                            milliseconds: 300));
                                                    _isSelecting = false;

                                                    Get.back();
                                                  }
                                                } catch (e) {
                                                  _isSelecting = false;
                                                }
                                              },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            gradient: isCurrentChapter
                                                ? LinearGradient(
                                                    colors: [
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary
                                                          .withOpacity(0.8),
                                                    ],
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                  )
                                                : null,
                                            color: isCurrentChapter
                                                ? null
                                                : Theme.of(context)
                                                    .colorScheme
                                                    .surface,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: isCurrentChapter
                                                ? Border.all(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .primary,
                                                    width: 2,
                                                  )
                                                : Border.all(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .outline
                                                        .withOpacity(0.2),
                                                  ),
                                            boxShadow: isCurrentChapter
                                                ? [
                                                    BoxShadow(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .primary
                                                          .withOpacity(0.3),
                                                      offset:
                                                          const Offset(0, 2),
                                                      blurRadius: 6,
                                                      spreadRadius: 0,
                                                    ),
                                                  ]
                                                : null,
                                          ),
                                          child: Center(
                                            child: Text(
                                              chapter.title.toString(),
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                                color: isCurrentChapter
                                                    ? Theme.of(context)
                                                        .colorScheme
                                                        .onPrimary
                                                    : Theme.of(context)
                                                        .colorScheme
                                                        .onSurface,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTestamentChip(String testament) {
    bool isSelected = selectedTestament == testament;
    return GestureDetector(
      onTap: () => setState(() => selectedTestament = testament),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline.withOpacity(0.3),
          ),
        ),
        child: Text(
          testament,
          style: TextStyle(
            color: isSelected
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  List<Book> _getFilteredBooks(List<Book> books) {
    return books.where((book) {
      bool matchesSearch =
          book.title.toLowerCase().contains(searchQuery.toLowerCase());
      bool matchesTestament =
          selectedTestament == 'All' || book.testament == selectedTestament;
      return matchesSearch && matchesTestament;
    }).toList();
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 64,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'No books found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filter',
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
            ),
          ),
        ],
      ),
    );
  }
}
