import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/daily_record.dart';
import '../services/storage_service.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  final StorageService _storageService = StorageService();
  
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  
  Map<DateTime, DailyRecord> _recordsMap = {};
  bool _isLoading = true;

  final Color primaryGreen = const Color(0xFF2C4A3B);
  final Color cardBg = const Color(0xFFFAFAF7);
  final Color beigeBg = const Color(0xFFEAE5DB);
  final Color mutedGreen = const Color(0xFF4A725D);
  final Color goldAccent = const Color(0xFFC9941D);

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _loadAllRecords();
    StorageService.updateNotifier.addListener(_onStorageUpdate);
  }

  @override
  void dispose() {
    StorageService.updateNotifier.removeListener(_onStorageUpdate);
    super.dispose();
  }

  void _onStorageUpdate() {
    _loadAllRecords();
  }

  Future<void> _loadAllRecords() async {
    final records = await _storageService.getAllRecords();
    Map<DateTime, DailyRecord> map = {};
    for (var r in records) {
      DateTime parsed = DateTime.parse(r.date);
      // Normalize date to remove time components
      DateTime normalized = DateTime.utc(parsed.year, parsed.month, parsed.day);
      map[normalized] = r;
    }
    
    if (mounted) {
      setState(() {
        _recordsMap = map;
        _isLoading = false;
      });
    }
  }

  List<DailyRecord> _getEventsForDay(DateTime day) {
    DateTime normalized = DateTime.utc(day.year, day.month, day.day);
    if (_recordsMap.containsKey(normalized)) {
      return [_recordsMap[normalized]!];
    }
    return [];
  }

  int _calculateScore(DailyRecord record) {
    int score = 0;
    if (record.fajr) score += 10;
    if (record.zhur) score += 10;
    if (record.asar) score += 10;
    if (record.magrib) score += 10;
    if (record.isha) score += 10;
    if (record.quranRecited) score += 20;
    if (record.parentsKhidmat) score += 15;
    if (record.helpedSomeone) score += 15;
    return score > 100 ? 100 : score;
  }

  int _countPrayers(DailyRecord record) {
    int count = 0;
    if (record.fajr) count++;
    if (record.zhur) count++;
    if (record.asar) count++;
    if (record.magrib) count++;
    if (record.isha) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0E6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Deeds Journal",
          style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: primaryGreen))
          : Column(
              children: [
                _buildCalendar(),
                const SizedBox(height: 16),
                Expanded(
                  child: _buildDayDetails(),
                ),
              ],
            ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(16),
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
      child: TableCalendar<DailyRecord>(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: _focusedDay,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        eventLoader: _getEventsForDay,
        startingDayOfWeek: StartingDayOfWeek.monday,
        calendarStyle: CalendarStyle(
          outsideDaysVisible: false,
          weekendTextStyle: TextStyle(color: primaryGreen.withValues(alpha: 0.6)),
          defaultTextStyle: TextStyle(color: primaryGreen),
          todayDecoration: BoxDecoration(
            color: beigeBg,
            shape: BoxShape.circle,
          ),
          todayTextStyle: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold),
          selectedDecoration: BoxDecoration(
            color: primaryGreen,
            shape: BoxShape.circle,
          ),
          markerDecoration: BoxDecoration(
            color: goldAccent,
            shape: BoxShape.circle,
          ),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: true,
          titleCentered: true,
          formatButtonShowsNext: false,
          titleTextStyle: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold, fontSize: 16),
          formatButtonDecoration: BoxDecoration(
            color: beigeBg,
            borderRadius: BorderRadius.circular(12),
          ),
          formatButtonTextStyle: TextStyle(color: primaryGreen, fontWeight: FontWeight.w600),
          leftChevronIcon: Icon(Icons.chevron_left_rounded, color: primaryGreen),
          rightChevronIcon: Icon(Icons.chevron_right_rounded, color: primaryGreen),
        ),
        onDaySelected: (selectedDay, focusedDay) {
          if (!isSameDay(_selectedDay, selectedDay)) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
            });
          }
        },
        onFormatChanged: (format) {
          if (_calendarFormat != format) {
            setState(() {
              _calendarFormat = format;
            });
          }
        },
        onPageChanged: (focusedDay) {
          _focusedDay = focusedDay;
        },
      ),
    );
  }

  Widget _buildDayDetails() {
    final records = _getEventsForDay(_selectedDay!);
    
    if (records.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Opacity(opacity: 0.2, child: SvgPicture.asset('assets/images/nav_journal.svg', width: 60, height: 60, colorFilter: ColorFilter.mode(primaryGreen, BlendMode.srcIn))),
            const SizedBox(height: 16),
            Text(
              "No deeds recorded on this day.",
              style: TextStyle(color: primaryGreen.withValues(alpha: 0.6), fontSize: 16),
            ),
          ],
        ),
      );
    }

    final record = records.first;
    final score = _calculateScore(record);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      physics: const BouncingScrollPhysics(),
      children: [
        Container(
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    DateFormat('EEEE, MMM d').format(_selectedDay!),
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      color: primaryGreen,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: beigeBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Score: $score%",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: primaryGreen,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildMiniBadge("badge_prayers", _countPrayers(record), "5", "Prayers"),
                  _buildMiniBadge("badge_quran", record.quranRecited ? 1 : 0, "1", "Quran"),
                  _buildMiniBadge("badge_darood", record.daroodCount, "", "Darood"),
                  _buildMiniBadge("badge_service", record.parentsKhidmat ? 1 : 0, "1", "Service"),
                  _buildMiniBadge("badge_deed", record.helpedSomeone ? 1 : 0, "1", "Deed"),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMiniBadge(String svgName, int value, String total, String label) {
    bool isDarood = total == "";
    bool isComplete = isDarood ? value > 0 : value == int.parse(total);
    
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: isComplete ? mutedGreen : beigeBg,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Opacity(
              opacity: isComplete ? 1.0 : 0.4,
              child: SvgPicture.asset(
                'assets/images/$svgName.svg',
                width: 26,
                height: 26,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          isDarood ? "$value" : "$value/$total",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isComplete ? primaryGreen : primaryGreen.withValues(alpha: 0.6),
            fontSize: 12,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: primaryGreen.withValues(alpha: 0.6),
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
