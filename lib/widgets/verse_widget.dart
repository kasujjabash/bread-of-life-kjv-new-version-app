import 'package:flutter/material.dart';
import 'package:kjv/models/verse.dart';
import 'package:kjv/providers/main_provider.dart';
import 'package:provider/provider.dart';
import 'package:kjv/services/highlight_service.dart';

class VerseWidget extends StatelessWidget {
  final Verse verse;
  final int index;
  const VerseWidget({super.key, required this.verse, required this.index});

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, mainProvider, child) {
        bool isSelected = mainProvider.selectedVerses.any((e) => e == verse);
        String reference = "${verse.book}|${verse.chapter}|${verse.verse}";
        return FutureBuilder<bool>(
          future: HighlightService.isHighlighted(reference),
          builder: (context, snapshot) {
            bool isHighlighted = snapshot.data ?? false;
            return ListTile(
              onTap: () async {
                // Toggle highlight on long press, select on tap
                mainProvider.toggleVerse(verse: verse);
              },
              onLongPress: () async {
                if (isHighlighted) {
                  await HighlightService.removeHighlight(reference);
                } else {
                  await HighlightService.saveHighlight(reference);
                }
                // Force rebuild to update highlight
                (context as Element).markNeedsBuild();
              },
              title: RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                  children: <TextSpan>[
                    TextSpan(
                      text: verse.verse == 1
                          ? "${verse.chapter}"
                          : "${verse.verse.toString()} ",
                      style: TextStyle(
                        fontSize: verse.verse == 1 ? 45 : 18,
                        fontWeight: verse.verse == 1
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    TextSpan(
                      text: verse.text.trim(),
                      style: TextStyle(
                        fontSize: 18,
                        color: isHighlighted
                            ? Colors.amber[900]
                            : isSelected
                                ? Theme.of(context).colorScheme.primary
                                : null,
                        backgroundColor:
                            isHighlighted ? Colors.amber[100] : null,
                        decorationColor: Theme.of(context).colorScheme.primary,
                        decorationStyle: TextDecorationStyle.dotted,
                        decoration:
                            isSelected ? TextDecoration.underline : null,
                      ),
                    ),
                  ],
                ),
              ),
              // No trailing icon for highlight
            );
          },
        );
      },
    );
  }
}
