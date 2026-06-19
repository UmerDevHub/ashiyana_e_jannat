import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/daily_record.dart';
import '../services/storage_service.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final StorageService _storageService = StorageService();
  List<DailyRecord> _allRecords = [];
  bool _isLoading = true;
  
  String _selectedFilter = 'This Month';
  final List<String> _filters = ['This Week', 'This Month', 'This Year', 'All Time'];

  final Color primaryGreen = const Color(0xFF2C4A3B);
  final Color cardBg = const Color(0xFFFAFAF7);
  final Color beigeBg = const Color(0xFFEAE5DB);
  final Color mutedGreen = const Color(0xFF4A725D);

  @override
  void initState() {
    super.initState();
    _loadRecords();
    StorageService.updateNotifier.addListener(_onStorageUpdate);
  }

  @override
  void dispose() {
    StorageService.updateNotifier.removeListener(_onStorageUpdate);
    super.dispose();
  }

  void _onStorageUpdate() {
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    final records = await _storageService.getAllRecords();
    
    // Sort descending (newest first)
    records.sort((a, b) => b.date.compareTo(a.date));
    
    if (mounted) {
      setState(() {
        _allRecords = records;
        _isLoading = false;
      });
    }
  }

  List<DailyRecord> _getFilteredRecords() {
    final now = DateTime.now();
    return _allRecords.where((record) {
      DateTime recordDate;
      try {
        recordDate = DateTime.parse(record.date);
      } catch (e) {
        return false;
      }

      if (_selectedFilter == 'This Week') {
        // Last 7 days including today
        final difference = now.difference(recordDate).inDays;
        return difference >= 0 && difference < 7;
      } else if (_selectedFilter == 'This Month') {
        return recordDate.month == now.month && recordDate.year == now.year;
      } else if (_selectedFilter == 'This Year') {
        return recordDate.year == now.year;
      }
      return true; // All Time
    }).toList();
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
    if (score > 100) score = 100;
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final filteredRecords = _getFilteredRecords();

    if (_isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F0E6),
        body: Center(child: CircularProgressIndicator(color: primaryGreen)),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF4F0E6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Deeds History",
          style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildFilterBar(),
          Expanded(
            child: filteredRecords.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history_rounded, size: 80, color: primaryGreen.withValues(alpha: 0.2)),
                        const SizedBox(height: 24),
                        Text(
                          "No deeds found for $_selectedFilter.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: primaryGreen.withValues(alpha: 0.6), height: 1.5),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 100),
                    physics: const BouncingScrollPhysics(),
                    itemCount: filteredRecords.length,
                    itemBuilder: (context, index) {
                      final record = filteredRecords[index];
                      final score = _calculateScore(record);
                      
                      DateTime parsedDate;
                      try {
                        parsedDate = DateTime.parse(record.date);
                      } catch (e) {
                        parsedDate = DateTime.now();
                      }
                      String formattedDate = DateFormat('EEEE, MMM d, yyyy').format(parsedDate);

                      return _buildHistoryCard(record, formattedDate, score);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return Container(
      height: 50,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = filter == _selectedFilter;

          return GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() {
                _selectedFilter = filter;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? mutedGreen : beigeBg,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? mutedGreen : Colors.grey.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                filter,
                style: TextStyle(
                  color: isSelected ? Colors.white : primaryGreen.withValues(alpha: 0.7),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHistoryCard(DailyRecord record, String formattedDate, int score) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
                formattedDate,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: primaryGreen,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: beigeBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "$score% Score",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryGreen,
                    fontSize: 12,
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
    );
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

  Widget _buildMiniBadge(String svgName, int value, String total, String label) {
    bool isDarood = total == "";
    bool isComplete = isDarood ? value > 0 : value == int.parse(total);
    
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: isComplete ? mutedGreen : beigeBg,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Opacity(
              opacity: isComplete ? 1.0 : 0.4,
              child: SvgPicture.asset(
                'assets/images/$svgName.svg',
                width: 28,
                height: 28,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          isDarood ? "$value" : "$value/$total",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isComplete ? primaryGreen : primaryGreen.withValues(alpha: 0.6),
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: primaryGreen.withValues(alpha: 0.6),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
