import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/daily_record.dart';
import '../services/storage_service.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final StorageService _storageService = StorageService();
  List<DailyRecord> _records = [];
  bool _isLoading = true;

  final Color primaryGreen = const Color(0xFF2C4A3B);
  final Color cardBg = const Color(0xFFFAFAF7);
  final Color beigeBg = const Color(0xFFEAE5DB);
  final Color mutedGreen = const Color(0xFF4A725D);
  final Color goldAccent = const Color(0xFFC9941D);

  @override
  void initState() {
    super.initState();
    _loadData();
    StorageService.updateNotifier.addListener(_onStorageUpdate);
  }

  @override
  void dispose() {
    StorageService.updateNotifier.removeListener(_onStorageUpdate);
    super.dispose();
  }

  void _onStorageUpdate() {
    _loadData();
  }

  Future<void> _loadData() async {
    final records = await _storageService.getAllRecords();
    
    // Sort records by date ascending for charts
    records.sort((a, b) => a.date.compareTo(b.date));
    
    if (mounted) {
      setState(() {
        _records = records;
        _isLoading = false;
      });
    }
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
    if (_isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F0E6),
        body: Center(child: CircularProgressIndicator(color: primaryGreen)),
      );
    }

    // Prepare data for the last 7 recorded days
    final last7Records = _records.length > 7 
        ? _records.sublist(_records.length - 7) 
        : _records;

    int totalDarood = _records.fold(0, (sum, item) => sum + item.daroodCount);
    int totalPrayers = _records.fold(0, (sum, item) => sum + _countPrayers(item));
    int totalGoodDeeds = _records.where((r) => r.helpedSomeone).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F0E6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Insights & Analytics",
          style: TextStyle(color: primaryGreen, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _records.isEmpty
          ? Center(
              child: Text(
                "No data available for analytics yet.",
                style: TextStyle(color: primaryGreen.withValues(alpha: 0.6)),
              ),
            )
          : ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildSummaryRow(totalPrayers, totalDarood, totalGoodDeeds),
                const SizedBox(height: 24),
                _buildPrayerBarChart(last7Records),
                const SizedBox(height: 24),
                _buildDaroodLineChart(last7Records),
                const SizedBox(height: 24),
                _buildScoreTrendChart(last7Records),
                const SizedBox(height: 40),
              ],
            ),
    );
  }

  Widget _buildSummaryRow(int totalPrayers, int totalDarood, int totalGoodDeeds) {
    return Row(
      children: [
        Expanded(child: _buildStatCard("Total Prayers", "$totalPrayers", "badge_prayers")),
        const SizedBox(width: 12),
        Expanded(child: _buildStatCard("Darood", _formatNumber(totalDarood), "badge_darood")),
        const SizedBox(width: 12),
        Expanded(child: _buildStatCard("Good Deeds", "$totalGoodDeeds", "badge_deed")),
      ],
    );
  }

  String _formatNumber(int num) {
    if (num > 999) {
      return "${(num / 1000).toStringAsFixed(1)}k";
    }
    return num.toString();
  }

  Widget _buildStatCard(String title, String value, String svgName) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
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
        children: [
          Opacity(
            opacity: 0.6,
            child: SvgPicture.asset('assets/images/$svgName.svg', width: 28, height: 28),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: primaryGreen,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: primaryGreen.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerBarChart(List<DailyRecord> records) {
    return _buildChartCard(
      title: "Prayers (Last 7 Days)",
      child: AspectRatio(
        aspectRatio: 1.5,
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 5,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (double value, TitleMeta meta) {
                    if (value.toInt() >= records.length) return const SizedBox.shrink();
                    final date = DateTime.parse(records[value.toInt()].date);
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        DateFormat('E').format(date),
                        style: TextStyle(color: primaryGreen.withValues(alpha: 0.6), fontSize: 12),
                      ),
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  interval: 1,
                  reservedSize: 28,
                  getTitlesWidget: (value, meta) {
                    if (value % 1 != 0) return const SizedBox.shrink();
                    return Text(
                      value.toInt().toString(),
                      style: TextStyle(color: primaryGreen.withValues(alpha: 0.6), fontSize: 12),
                    );
                  },
                ),
              ),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 1,
              getDrawingHorizontalLine: (value) => FlLine(
                color: beigeBg.withValues(alpha: 0.5),
                strokeWidth: 1,
              ),
            ),
            borderData: FlBorderData(show: false),
            barGroups: List.generate(records.length, (index) {
              final count = _countPrayers(records[index]);
              return BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: count.toDouble(),
                    color: count == 5 ? goldAccent : mutedGreen,
                    width: 16,
                    borderRadius: BorderRadius.circular(4),
                    backDrawRodData: BackgroundBarChartRodData(
                      show: true,
                      toY: 5,
                      color: beigeBg,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildDaroodLineChart(List<DailyRecord> records) {
    if (records.isEmpty) return const SizedBox.shrink();
    
    double maxDarood = 0;
    for (var r in records) {
      if (r.daroodCount > maxDarood) maxDarood = r.daroodCount.toDouble();
    }
    if (maxDarood == 0) maxDarood = 100;

    return _buildChartCard(
      title: "Darood Trend (Last 7 Days)",
      child: AspectRatio(
        aspectRatio: 1.5,
        child: LineChart(
          LineChartData(
            lineTouchData: const LineTouchData(enabled: true),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (value) => FlLine(
                color: beigeBg.withValues(alpha: 0.5),
                strokeWidth: 1,
              ),
            ),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (double value, TitleMeta meta) {
                    if (value.toInt() >= records.length || value.toInt() < 0) return const SizedBox.shrink();
                    final date = DateTime.parse(records[value.toInt()].date);
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        DateFormat('E').format(date),
                        style: TextStyle(color: primaryGreen.withValues(alpha: 0.6), fontSize: 12),
                      ),
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      value.toInt().toString(),
                      style: TextStyle(color: primaryGreen.withValues(alpha: 0.6), fontSize: 10),
                    );
                  },
                ),
              ),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            borderData: FlBorderData(show: false),
            minX: 0,
            maxX: (records.length - 1).toDouble(),
            minY: 0,
            maxY: maxDarood * 1.2,
            lineBarsData: [
              LineChartBarData(
                spots: List.generate(records.length, (index) {
                  return FlSpot(index.toDouble(), records[index].daroodCount.toDouble());
                }),
                isCurved: true,
                color: primaryGreen,
                barWidth: 3,
                isStrokeCapRound: true,
                dotData: const FlDotData(show: true),
                belowBarData: BarAreaData(
                  show: true,
                  color: primaryGreen.withValues(alpha: 0.1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreTrendChart(List<DailyRecord> records) {
    return _buildChartCard(
      title: "Daily Score % (Last 7 Days)",
      child: AspectRatio(
        aspectRatio: 1.5,
        child: LineChart(
          LineChartData(
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              getDrawingHorizontalLine: (value) => FlLine(
                color: beigeBg.withValues(alpha: 0.5),
                strokeWidth: 1,
              ),
            ),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (double value, TitleMeta meta) {
                    if (value.toInt() >= records.length || value.toInt() < 0) return const SizedBox.shrink();
                    final date = DateTime.parse(records[value.toInt()].date);
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        DateFormat('E').format(date),
                        style: TextStyle(color: primaryGreen.withValues(alpha: 0.6), fontSize: 12),
                      ),
                    );
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  interval: 25,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      "${value.toInt()}",
                      style: TextStyle(color: primaryGreen.withValues(alpha: 0.6), fontSize: 12),
                    );
                  },
                ),
              ),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            borderData: FlBorderData(show: false),
            minX: 0,
            maxX: (records.length - 1).toDouble(),
            minY: 0,
            maxY: 100,
            lineBarsData: [
              LineChartBarData(
                spots: List.generate(records.length, (index) {
                  return FlSpot(index.toDouble(), _calculateScore(records[index]).toDouble());
                }),
                isCurved: true,
                color: goldAccent,
                barWidth: 3,
                isStrokeCapRound: true,
                dotData: const FlDotData(show: true),
                belowBarData: BarAreaData(
                  show: true,
                  color: goldAccent.withValues(alpha: 0.15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChartCard({required String title, required Widget child}) {
    return Container(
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
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: primaryGreen,
            ),
          ),
          const SizedBox(height: 24),
          child,
        ],
      ),
    );
  }
}
