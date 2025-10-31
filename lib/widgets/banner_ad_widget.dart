import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  // Production Ad Unit IDs
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return 'ca-app-pub-7182836201397606/6027248761'; // Your real Android banner
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3940256099942544/2934735716'; // iOS test banner (update when you have iOS ID)
    }
    throw UnsupportedError('Unsupported platform');
  }

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    debugPrint('🔥 Attempting to load banner ad with ID: $bannerAdUnitId');
    _bannerAd = BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          setState(() {
            _isAdLoaded = true;
          });
          debugPrint('✅ Banner ad loaded successfully');
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          debugPrint('❌ Banner ad failed to load: ${error.message}');
          debugPrint('❌ Error code: ${error.code}');
          debugPrint('❌ Error domain: ${error.domain}');
          ad.dispose();
        },
        onAdOpened: (Ad ad) => debugPrint('📱 Banner ad opened'),
        onAdClosed: (Ad ad) => debugPrint('📱 Banner ad closed'),
      ),
    );
    debugPrint('🔄 Starting ad load...');
    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAdLoaded || _bannerAd == null) {
      return const SizedBox(
        height: 50,
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      constraints: const BoxConstraints(
        maxHeight: 60,
        minHeight: 50,
      ),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
