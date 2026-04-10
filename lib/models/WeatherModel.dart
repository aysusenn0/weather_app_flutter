class WeatherModel {
  final String icon;
  final String description;
  final String durum;
  final String derece;
  final String min;
  final String max;
  final String gece;
  final String nem;

  WeatherModel(
    this.icon,
    this.description,
    this.durum,
    this.derece,
    this.min,
    this.max,
    this.gece,
    this.nem,
  );

  WeatherModel.fromJson(Map<String, dynamic> json)
    : icon = json["icon"],
      description = json["description"],
      durum = json["durum"],
      derece = json["derece"],
      min = json["min"],
      max = json["max"],
      gece = json["gece"],
      nem = json["nem"];
}
