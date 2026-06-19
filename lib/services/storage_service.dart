import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/daily_record.dart';

class StorageService {
  static const String _recordsKey = 'daily_records';
  
  // A global reactive notifier that increments every time data is successfully updated
  static final ValueNotifier<int> updateNotifier = ValueNotifier<int>(0);

  Future<void> saveRecord(DailyRecord record) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Get existing records
    final String? recordsJsonString = prefs.getString(_recordsKey);
    List<dynamic> recordsList = [];
    if (recordsJsonString != null) {
      recordsList = jsonDecode(recordsJsonString);
    }

    // Remove existing record for the same date if it exists
    recordsList.removeWhere((item) => item['date'] == record.date);

    // Add the new record
    recordsList.add(record.toJson());

    // Save back to SharedPreferences
    await prefs.setString(_recordsKey, jsonEncode(recordsList));
    
    // Notify all active listeners across all screens
    updateNotifier.value++;
  }

  Future<DailyRecord?> getRecord(String date) async {
    final records = await getAllRecords();
    try {
      return records.firstWhere((record) => record.date == date);
    } catch (e) {
      return null; // Return null if not found
    }
  }

  Future<List<DailyRecord>> getAllRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final String? recordsJsonString = prefs.getString(_recordsKey);
    
    if (recordsJsonString == null) {
      return [];
    }

    final List<dynamic> recordsList = jsonDecode(recordsJsonString);
    final List<DailyRecord> records = recordsList
        .map((item) => DailyRecord.fromJson(item as Map<String, dynamic>))
        .toList();
        
    // Sort by date descending (newest first)
    records.sort((a, b) => b.date.compareTo(a.date));
    
    return records;
  }
}
