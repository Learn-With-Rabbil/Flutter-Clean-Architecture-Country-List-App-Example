class CountryModel {
  final int id;
  final String name;
  final String capital;
  final String shortDescription;
  final String flag;

  CountryModel({
    required this.id,
    required this.name,
    required this.capital,
    required this.shortDescription,
    required this.flag,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id'] as int,
      name: json['name'] as String,
      capital: json['capital'] as String,
      shortDescription: json['short_description'] as String,
      flag: json['flag'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'capital': capital,
      'short_description': shortDescription,
      'flag': flag,
    };
  }
}
