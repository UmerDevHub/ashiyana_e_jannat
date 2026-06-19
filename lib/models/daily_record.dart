class DailyRecord {
  final String date; // Format: YYYY-MM-DD
  final bool fajr;
  final bool zhur;
  final bool asar;
  final bool magrib;
  final bool isha;
  final bool quranRecited;
  final int daroodCount;
  final bool parentsKhidmat;
  final bool helpedSomeone;

  DailyRecord({
    required this.date,
    this.fajr = false,
    this.zhur = false,
    this.asar = false,
    this.magrib = false,
    this.isha = false,
    this.quranRecited = false,
    this.daroodCount = 0,
    this.parentsKhidmat = false,
    this.helpedSomeone = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'fajr': fajr,
      'zhur': zhur,
      'asar': asar,
      'magrib': magrib,
      'isha': isha,
      'quranRecited': quranRecited,
      'daroodCount': daroodCount,
      'parentsKhidmat': parentsKhidmat,
      'helpedSomeone': helpedSomeone,
    };
  }

  factory DailyRecord.fromJson(Map<String, dynamic> json) {
    return DailyRecord(
      date: json['date'] as String,
      fajr: json['fajr'] as bool? ?? false,
      zhur: json['zhur'] as bool? ?? false,
      asar: json['asar'] as bool? ?? false,
      magrib: json['magrib'] as bool? ?? false,
      isha: json['isha'] as bool? ?? false,
      quranRecited: json['quranRecited'] as bool? ?? false,
      daroodCount: json['daroodCount'] as int? ?? 0,
      parentsKhidmat: json['parentsKhidmat'] as bool? ?? false,
      helpedSomeone: json['helpedSomeone'] as bool? ?? false,
    );
  }
}
