import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/history_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/analytics_screen.dart';

void main() {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  
  runApp(const AshiyanaEJannatApp());
}

class AshiyanaEJannatApp extends StatelessWidget {
  const AshiyanaEJannatApp({super.key});

  Future<bool> _checkFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    final bool isFirstLaunch = prefs.getBool('isFirstLaunch') ?? true;
    if (isFirstLaunch) {
      await prefs.setBool('isFirstLaunch', false);
    }
    return isFirstLaunch;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ashiyana e Jannat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F0E6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2C4A3B),
          primary: const Color(0xFF2C4A3B),
          secondary: const Color(0xFF4A725D),
        ),
        textTheme: GoogleFonts.outfitTextTheme(Theme.of(context).textTheme).apply(
          bodyColor: const Color(0xFF2C4A3B),
          displayColor: const Color(0xFF2C4A3B),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFFAFAF7),
          selectedItemColor: Color(0xFF2C4A3B), 
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: FutureBuilder<bool>(
        future: _checkFirstLaunch(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Show the splash screen instantly while checking preferences
            return const SplashScreen(isReturningUser: true);
          }
          final isFirstLaunch = snapshot.data ?? false;
          // Whether first launch or returning, show the splash screen so the user sees quotes!
          return SplashScreen(isReturningUser: !isFirstLaunch);
        },
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  
  final List<Widget> _screens = [
    const HomeScreen(),
    const JournalScreen(),
    const AnalyticsScreen(),
    const HistoryScreen(),
  ];

  // Keep track of which screens have been visited
  final List<bool> _initializedScreens = [true, false, false, false];

  void _onItemTapped(int index) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedIndex = index;
      _initializedScreens[index] = true; // Mark as visited
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: List.generate(_screens.length, (index) {
          // Only build the screen if it has been visited, otherwise return an empty SizedBox
          return _initializedScreens[index] ? _screens[index] : const SizedBox.shrink();
        }),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAF7),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2C4A3B).withValues(alpha: 0.05),
              blurRadius: 15,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
            child: BottomNavigationBar(
              items: [
                BottomNavigationBarItem(
                  icon: Opacity(opacity: 0.5, child: SvgPicture.asset('assets/images/nav_home.svg', width: 24, height: 24)),
                  activeIcon: SvgPicture.asset('assets/images/nav_home.svg', width: 28, height: 28),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Opacity(opacity: 0.5, child: SvgPicture.asset('assets/images/nav_journal.svg', width: 24, height: 24)),
                  activeIcon: SvgPicture.asset('assets/images/nav_journal.svg', width: 28, height: 28),
                  label: 'Journal',
                ),
                BottomNavigationBarItem(
                  icon: Opacity(opacity: 0.5, child: SvgPicture.asset('assets/images/nav_analytics.svg', width: 24, height: 24)),
                  activeIcon: SvgPicture.asset('assets/images/nav_analytics.svg', width: 28, height: 28),
                  label: 'Analytics',
                ),
                BottomNavigationBarItem(
                  icon: Opacity(opacity: 0.5, child: SvgPicture.asset('assets/images/nav_history.svg', width: 24, height: 24)),
                  activeIcon: SvgPicture.asset('assets/images/nav_history.svg', width: 28, height: 28),
                  label: 'History',
                ),
              ],
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              backgroundColor: Colors.transparent,
              elevation: 0,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
              type: BottomNavigationBarType.fixed,
            ),
          ),
        ),
      ),
    );
  }
}
