class HeatmapDayModel {
  final String date;
  final int count;

  const HeatmapDayModel({required this.date, required this.count});

  DateTime get dateTime => DateTime.parse(date).toLocal();

  factory HeatmapDayModel.fromJson(Map<String, dynamic> json) {
    return HeatmapDayModel(
      date: json['date'] ?? '',
      count: json['count'] ?? 0,
    );
  }
}