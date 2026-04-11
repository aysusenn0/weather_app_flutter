class WeatherModel {
  final String date;
  final String day;
  final String icon;
  final String description;
  final String status;
  final String derece;
  final String min;
  final String max;
  final String gece;
  final String nem;

  WeatherModel({
    required this.date,
    required this.day,
    required this.icon,
    required this.description,
    required this.status,
    required this.derece,
    required this.min,
    required this.max,
    required this.gece,
    required this.nem,
  });

  WeatherModel.fromJson(Map<String, dynamic> json)
      : date = json["date"] ?? "",
        day = json["day"] ?? "",
        icon = json["icon"] ?? "",
        description = json["description"] ?? "",
        status = json["status"] ?? "",
        derece = json["degree"] ?? "",
        min = json["min"] ?? "",
        max = json["max"] ?? "",
        gece = json["night"] ?? "",
        nem = json["humidity"] ?? "";
}
