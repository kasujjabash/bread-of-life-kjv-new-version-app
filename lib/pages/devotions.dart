import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/devotions_provider.dart';
import '../widgets/devotions_tile.dart';
import '../widgets/banner_ad_widget.dart';
import 'devotion_details.dart';

class Devotions extends StatelessWidget {
  const Devotions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Devotions'),
        centerTitle: true,
      ),
      body: Consumer<DevotionsProvider>(
        builder: (context, provider, _) {
          final devotions = provider.devotions;
          final devotionOfTheDay = provider.devotionOfTheDay;
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  itemCount: devotions.length + 1, // +1 for devotion of day
                  separatorBuilder: (context, i) => const SizedBox(height: 0),
                  itemBuilder: (context, i) {
                    if (i == 0) {
                      // Highlighted devotion of the day
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => DevotionDetailsScreen(
                                    devotion: devotionOfTheDay),
                              ),
                            );
                          },
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.asset(
                                  devotionOfTheDay.imageUrl,
                                  height: 180,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.black.withOpacity(0.4),
                                        Colors.black.withOpacity(0.7),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Positioned.fill(
                                child: Container(
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 24),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Devotion of the Day',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                          shadows: [
                                            Shadow(
                                              offset: const Offset(0, 2),
                                              blurRadius: 4,
                                              color:
                                                  Colors.black.withOpacity(0.8),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        devotionOfTheDay.title,
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall
                                            ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          shadows: [
                                            Shadow(
                                              offset: const Offset(0, 2),
                                              blurRadius: 6,
                                              color:
                                                  Colors.black.withOpacity(0.9),
                                            ),
                                          ],
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return DevotionsTile(
                          devotion: devotions[
                              i - 1]); // -1 because of devotion of day
                    }
                  },
                ),
              ),
              // Banner Ad at the bottom
              const SafeArea(
                child: BannerAdWidget(),
              ),
            ],
          );
        },
      ),
    );
  }
}
