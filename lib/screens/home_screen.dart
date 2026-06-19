import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import '../models/daily_record.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final StorageService _storageService = StorageService();
  late DailyRecord _record;
  bool _isLoading = true;

  final TextEditingController _daroodController = TextEditingController();

  final Color primaryGreen = const Color(0xFF2C4A3B);
  final Color cardBg = const Color(0xFFFAFAF7);
  final Color beigeBg = const Color(0xFFEAE5DB);
  final Color mutedGreen = const Color(0xFF4A725D);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadTodayRecord();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _daroodController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkMidnightRefresh();
    }
  }

  void _checkMidnightRefresh() {
    if (_isLoading) return;
    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    if (_record.date != todayStr) {
      // Midnight passed while app was backgrounded! Refresh the screen.
      setState(() {
        _isLoading = true;
      });
      _loadTodayRecord();
    }
  }

  Future<void> _loadTodayRecord() async {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final record = await _storageService.getRecord(today);
    
    if (mounted) {
      setState(() {
        _record = record ?? DailyRecord(date: today);
        _daroodController.text = _record.daroodCount > 0 ? _record.daroodCount.toString() : "";
        _isLoading = false;
      });
    }
  }

  void _updateRecord(DailyRecord newRecord) {
    HapticFeedback.lightImpact();
    setState(() {
      _record = newRecord;
    });
    _storageService.saveRecord(_record);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F0E6),
        body: Center(child: CircularProgressIndicator(color: primaryGreen)),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F0E6),
      body: Stack(
        children: [
          // Background Mosque Silhouette
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              'assets/images/mosque_bg.svg',
              fit: BoxFit.cover,
            ),
          ),
          
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                _buildPrayersCard(),
                const SizedBox(height: 16),
                _buildYesNoCard(
                  "2 - QURAN RECITATION",
                  "Did you recite the Holy Quran or complete a Surah today?",
                  'assets/images/quran.svg',
                  _record.quranRecited,
                  (val) => _updateRecord(_recordWith(quranRecited: val)),
                ),
                const SizedBox(height: 16),
                _buildDaroodCard(),
                const SizedBox(height: 16),
                _buildYesNoCard(
                  "4 - PARENTS SERVICE & DUA",
                  "Did you serve your parents today, or pray for them if they passed away?",
                  'assets/images/parents.svg',
                  _record.parentsKhidmat,
                  (val) => _updateRecord(_recordWith(parentsKhidmat: val)),
                ),
                const SizedBox(height: 16),
                _buildYesNoCard(
                  "5 - DAILY GOOD DEED",
                  "Did you help someone in need today?",
                  'assets/images/gift.svg',
                  _record.helpedSomeone,
                  (val) => _updateRecord(_recordWith(helpedSomeone: val)),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return "Subh-e-Bakhair"; // Good Morning
    } else if (hour >= 12 && hour < 17) {
      return "Dopahar Bakhair"; // Good Afternoon
    } else if (hour >= 17 && hour < 20) {
      return "Sham-e-Bakhair"; // Good Evening
    } else {
      return "Shab-e-Bakhair"; // Good Night
    }
  }

  Widget _buildHeader() {
    final todayDate = DateFormat('EEEE, MMMM d').format(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/images/logo.svg', width: 44, height: 44),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ashiyana",
                  style: TextStyle(color: primaryGreen, fontSize: 20, fontWeight: FontWeight.w900, height: 1.0),
                ),
                Text(
                  "e Jannat",
                  style: TextStyle(color: primaryGreen, fontSize: 18, fontWeight: FontWeight.bold, height: 1.0),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 32),
        Text(
          _getGreeting(),
          style: TextStyle(
            color: primaryGreen,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Keep track of your deeds.",
          style: TextStyle(
            color: primaryGreen.withValues(alpha: 0.8),
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(Icons.calendar_today_rounded, color: primaryGreen.withValues(alpha: 0.6), size: 16),
            const SizedBox(width: 6),
            Text(
              todayDate,
              style: TextStyle(
                color: primaryGreen.withValues(alpha: 0.8),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPrayersCard() {
    return _buildCardBase(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "1 - FIVE DAILY PRAYERS",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: primaryGreen,
                ),
              ),
              SvgPicture.asset('assets/images/prayers_icon.svg', width: 40, height: 40),
            ],
          ),
          const SizedBox(height: 12),
          _buildDivider(),
          _buildPrayerRow("Fajr", 'assets/images/fajr.svg', _record.fajr, (val) => _updateRecord(_recordWith(fajr: val))),
          _buildDivider(),
          _buildPrayerRow("Dhuhr", 'assets/images/dhuhr.svg', _record.zhur, (val) => _updateRecord(_recordWith(zhur: val))),
          _buildDivider(),
          _buildPrayerRow("Asr", 'assets/images/asr.svg', _record.asar, (val) => _updateRecord(_recordWith(asar: val))),
          _buildDivider(),
          _buildPrayerRow("Maghrib", 'assets/images/maghrib.svg', _record.magrib, (val) => _updateRecord(_recordWith(magrib: val))),
          _buildDivider(),
          _buildPrayerRow("Isha", 'assets/images/isha.svg', _record.isha, (val) => _updateRecord(_recordWith(isha: val))),
        ],
      ),
    );
  }

  Widget _buildPrayerRow(String name, String svgPath, bool isDone, Function(bool) onToggle) {
    return InkWell(
      onTap: () => onToggle(!isDone),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SvgPicture.asset(svgPath, width: 44, height: 44),
                ),
                const SizedBox(width: 16),
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: primaryGreen,
                  ),
                ),
              ],
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? mutedGreen : beigeBg,
              ),
              child: isDone
                  ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Divider(color: beigeBg.withValues(alpha: 0.5), thickness: 1),
    );
  }

  Widget _buildYesNoCard(String title, String subtitle, String svgPath, bool isCompleted, Function(bool) onToggle) {
    return _buildCardBase(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: primaryGreen,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: primaryGreen.withValues(alpha: 0.8),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SvgPicture.asset(svgPath, width: 64, height: 64),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildPillButton(
                  "Yes",
                  Icons.check_circle_outline_rounded,
                  isCompleted,
                  () => onToggle(true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildPillButton(
                  "No",
                  Icons.cancel_outlined,
                  !isCompleted,
                  () => onToggle(false),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPillButton(String text, IconData icon, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? mutedGreen : beigeBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? Colors.white : primaryGreen.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : primaryGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaroodCard() {
    return _buildCardBase(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "3 - DAROOD E PAAK COUNT",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: primaryGreen,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "How many times did you send blessings upon the Prophet (PBUH)?",
                      style: TextStyle(
                        fontSize: 14,
                        color: primaryGreen.withValues(alpha: 0.8),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SvgPicture.asset('assets/images/tasbih.svg', width: 64, height: 64),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCircleButton(Icons.remove_rounded, () {
                if (_record.daroodCount > 0) {
                  _updateDaroodCount(_record.daroodCount - 1);
                }
              }),
              Text(
                "${_record.daroodCount}",
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: primaryGreen,
                ),
              ),
              _buildCircleButton(Icons.add_rounded, () {
                _updateDaroodCount(_record.daroodCount + 1);
              }),
            ],
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              "Quantity",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: primaryGreen.withValues(alpha: 0.6),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 45,
            decoration: BoxDecoration(
              color: beigeBg.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: beigeBg),
            ),
            child: TextField(
              controller: _daroodController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: "( Enter count )",
                hintStyle: TextStyle(color: primaryGreen.withValues(alpha: 0.4)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.only(bottom: 8),
              ),
              onChanged: (val) {
                if (val.isNotEmpty) {
                  int? num = int.tryParse(val);
                  if (num != null) {
                    _updateRecord(_recordWith(daroodCount: num));
                  }
                } else {
                  _updateRecord(_recordWith(daroodCount: 0));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  void _updateDaroodCount(int count) {
    _daroodController.text = count.toString();
    _updateRecord(_recordWith(daroodCount: count));
  }

  Widget _buildCircleButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: beigeBg,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: primaryGreen, size: 28),
      ),
    );
  }

  Widget _buildCardBase({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: beigeBg.withValues(alpha: 0.6), width: 1),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }

  DailyRecord _recordWith({
    bool? fajr, bool? zhur, bool? asar, bool? magrib, bool? isha,
    bool? quranRecited, int? daroodCount, bool? parentsKhidmat, bool? helpedSomeone,
  }) {
    return DailyRecord(
      date: _record.date,
      fajr: fajr ?? _record.fajr,
      zhur: zhur ?? _record.zhur,
      asar: asar ?? _record.asar,
      magrib: magrib ?? _record.magrib,
      isha: isha ?? _record.isha,
      quranRecited: quranRecited ?? _record.quranRecited,
      daroodCount: daroodCount ?? _record.daroodCount,
      parentsKhidmat: parentsKhidmat ?? _record.parentsKhidmat,
      helpedSomeone: helpedSomeone ?? _record.helpedSomeone,
    );
  }
}
