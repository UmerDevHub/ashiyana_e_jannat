import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:math';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import '../main.dart'; // To navigate to MainScreen

class SplashScreen extends StatefulWidget {
  final bool isReturningUser;
  const SplashScreen({super.key, this.isReturningUser = false});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  
  final List<String> _quotes = [
    "Indeed, with hardship will be ease. (Qur'an 94:6)",
    "And He found you lost and guided you. (Qur'an 93:7)",
    "So remember Me; I will remember you. (Qur'an 2:152)",
    "He knows what is in every heart. (Qur'an 67:13)",
    "And Allah is the best of providers. (Qur'an 62:11)",
    "My mercy encompasses all things. (Qur'an 7:156)",
    "He is with you wherever you are. (Qur'an 57:4)",
    "Call upon Me; I will respond to you. (Qur'an 40:60)",
    "Indeed, Allah is with the patient. (Qur'an 2:153)",
    "Speak that which is gentle and good. (Qur'an 20:44)",
    "No soul is burdened beyond its capacity. (Qur'an 2:286)",
  ];
  late String _randomQuote;

  @override
  void initState() {
    super.initState();
    
    // Remove the native splash screen ONLY after the first frame of the Flutter app has fully rendered.
    // This ensures a 100% seamless transition from native to custom splash screen with zero white flash.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
    });
    
    _randomQuote = _quotes[Random().nextInt(_quotes.length)];
    
    // Setup the gorgeous fade, scale & slide animation
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.8, curve: Curves.easeIn)),
    );

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.8, curve: Curves.easeOutBack)),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic)),
    );

    _controller.forward();
    
    // Start precaching all SVG assets in the background
    _precacheSvgs();

    // Wait 1.5 seconds for new users, 2.0 seconds for returning users (so they can read the quote)
    final waitTime = widget.isReturningUser ? 2000 : 1500;
    
    Future.delayed(Duration(milliseconds: waitTime), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 500),
            pageBuilder: (context, animation, secondaryAnimation) => const MainScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      }
    });
  }

  Future<void> _precacheSvgs() async {
    final List<String> svgAssets = [
      'assets/images/asr.svg',
      'assets/images/badge_darood.svg',
      'assets/images/badge_deed.svg',
      'assets/images/badge_prayers.svg',
      'assets/images/badge_quran.svg',
      'assets/images/badge_service.svg',
      'assets/images/dhuhr.svg',
      'assets/images/fajr.svg',
      'assets/images/gift.svg',
      'assets/images/isha.svg',
      'assets/images/logo.svg',
      'assets/images/maghrib.svg',
      'assets/images/mosque_bg.svg',
      'assets/images/nav_analytics.svg',
      'assets/images/nav_history.svg',
      'assets/images/nav_home.svg',
      'assets/images/nav_journal.svg',
      'assets/images/parents.svg',
      'assets/images/prayers_icon.svg',
      'assets/images/quran.svg',
      'assets/images/tasbih.svg',
    ];

    for (final path in svgAssets) {
      try {
        final loader = SvgAssetLoader(path);
        await svg.cache.putIfAbsent(
          loader.cacheKey(null),
          () => loader.loadBytes(null),
        );
      } catch (e) {
        debugPrint('Failed to precache SVG asset: $path, error: $e');
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0E6), // Creamy beige background perfectly matching the UI
      body: Stack(
        children: [
          // Beautiful Mosque Skyline at the bottom
          Positioned.fill(
            child: SvgPicture.asset(
              'assets/images/mosque_bg.svg',
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
            ),
          ),
          
          // Animated Logo and Title in the center
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Hero(
                            tag: 'app_logo',
                            child: SvgPicture.asset(
                              'assets/images/logo.svg',
                              width: 140,
                              height: 140,
                            ),
                          ),
                          const SizedBox(height: 32),
                          const Text(
                            "Ashiyana",
                            style: TextStyle(
                              color: Color(0xFF2C4A3B), // Olive Green matching exactly
                              fontSize: 42,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2.0,
                              height: 1.0,
                            ),
                          ),
                          const Text(
                            "e Jannat",
                            style: TextStyle(
                              color: Color(0xFF2C4A3B),
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2.0,
                              height: 1.0,
                            ),
                          ),
                          if (widget.isReturningUser) ...[
                            const SizedBox(height: 40),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40.0),
                              child: Text(
                                _randomQuote,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Color(0xFF4A725D),
                                  fontSize: 16,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(height: 60),
                          ] else ...[
                            const SizedBox(height: 120), // Push slightly up from center
                            // Premium Gold Loading Spinner
                            const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: Color(0xFFC9941D), // Dark Gold
                                strokeWidth: 2.5,
                              ),
                            ),
                          ],
                        ],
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
  }
}
