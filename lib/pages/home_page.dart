import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:kjv/models/verse.dart';
import 'package:kjv/pages/books_page.dart';
import 'package:kjv/pages/search_page.dart';
import 'package:kjv/providers/main_provider.dart';
import 'package:kjv/services/read_last_index.dart';
import 'package:kjv/widgets/verse_widget.dart';
import 'package:kjv/widgets/my_drawer.dart';
import 'package:kjv/widgets/banner_ad_widget.dart';
import 'package:kjv/services/reading_progress_service.dart';

import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime? _sessionStartTime;

  @override
  void initState() {
    _sessionStartTime = DateTime.now();
    
    // We will resume to the last position the user was
    // Delayed execution to allow the UI to build before scrolling
    Future.delayed(
      const Duration(milliseconds: 100),
      () async {
        MainProvider mainProvider =
            Provider.of<MainProvider>(context, listen: false);

        // Read the last index and scroll to it
        await ReadLastIndex.execute().then(
          (index) {
            if (index != null) {
              mainProvider.scrollToIndex(index: index);
            }
          },
        );
      },
    );
    
    // Update daily streak when user opens the app
    ReadingProgressService.updateDailyStreak();
    
    super.initState();
  }

  @override
  void dispose() {
    // Track reading time when user leaves
    if (_sessionStartTime != null) {
      final sessionDuration = DateTime.now().difference(_sessionStartTime!);
      final minutes = sessionDuration.inMinutes;
      if (minutes > 0) {
        ReadingProgressService.addReadingTime(minutes);
      }
    }
    super.dispose();
  }

  // Process selected verses to create a formatted string
  String formattedSelectedVerses({required List<Verse> verses}) {
    String result = verses
        .map((e) => " [${e.book} ${e.chapter}:${e.verse}] ${e.text.trim()}")
        .join();

    return "$result [KJV]";
  }

  @override
  Widget build(BuildContext context) {
    // Using Consumer to listen to changes in MainProvider
    return Consumer<MainProvider>(
      builder: (context, mainProvider, child) {
        List<Verse> verses = mainProvider.verses;
        Verse? currentVerse = mainProvider.currentVerse;
        bool isSelected = mainProvider.selectedVerses.isNotEmpty;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            systemNavigationBarColor: Theme.of(context).colorScheme.surface,
            systemNavigationBarIconBrightness:
                Theme.of(context).brightness == Brightness.dark
                    ? Brightness.light
                    : Brightness.dark,
          ),
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: currentVerse == null || isSelected
                  ? null
                  : GestureDetector(
                      onTap: () {
                        // Navigate to BooksPage on tap
                        Get.to(
                          () => BooksPage(
                              chapterIdx: currentVerse.chapter,
                              bookIdx: currentVerse.book),
                          transition: Transition.leftToRight,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(currentVerse.book),
                          //dropdown icon
                          Icon(
                            Icons.arrow_drop_down_sharp,
                            size: 30,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ],
                      ),
                    ),
              actions: [
                if (isSelected)
                  IconButton(
                    onPressed: () async {
                      // Copy selected verses to clipboard
                      String string = formattedSelectedVerses(
                          verses: mainProvider.selectedVerses);
                      await FlutterClipboard.copy(string).then(
                        (_) => mainProvider.clearSelectedVerses(),
                      );
                    },
                    icon: const Icon(
                      Icons.copy_rounded,
                    ),
                  ),
                if (!isSelected)
                  IconButton(
                    onPressed: () async {
                      /// Navigate to [SearchPage] on tap
                      Get.to(
                        () => SearchPage(verses: verses),
                        transition: Transition.rightToLeft,
                      );
                    },
                    icon: const Icon(
                      Icons.search_rounded,
                    ),
                  ),
              ],
            ),
            drawer: const MyDrawer(),
            body: Column(
              children: [
                // Main content
                Expanded(
                  child: ScrollablePositionedList.builder(
                    itemCount: verses.length,
                    itemBuilder: (context, index) {
                      Verse verse = verses[index];
                      return VerseWidget(verse: verse, index: index);
                    },
                    itemScrollController: mainProvider.itemScrollController,
                    itemPositionsListener: mainProvider.itemPositionsListener,
                    scrollOffsetController: mainProvider.scrollOffsetController,
                    scrollOffsetListener: mainProvider.scrollOffsetListener,
                  ),
                ),
                // Banner Ad Widget
                const SafeArea(
                  child: BannerAdWidget(),
                ),
              ],
            ),
            // bottomNavigationBar: MyBottomNavBar(
            //   currentIndex: _selectedIndex,
            //   onTabChange: _onTabChange,
            // ),
          ),
        );
      },
    );
  }
}
