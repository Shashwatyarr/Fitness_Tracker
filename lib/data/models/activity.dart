class Activity {
  final int? id;
  final String title;
  final String type;
  final int durationMinutes;
  final int caloriesBurned;
  final DateTime date;

  Activity({
    this.id,
    required this.title,
    required this.type,
    required this.durationMinutes,
    required this.caloriesBurned,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'durationMinutes': durationMinutes,
      'caloriesBurned': caloriesBurned,
      'date': date.toIso8601String(),
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'],
      title: map['title'],
      type: map['type'],
      durationMinutes: map['durationMinutes'],
      caloriesBurned: map['caloriesBurned'],
      date: DateTime.parse(map['date']),
    );
  }
}
