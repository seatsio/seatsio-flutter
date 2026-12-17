class PriceModifier {
  final String key;
  final String name;
  final String color;

  PriceModifier({required this.key, required this.name, required this.color});

  factory PriceModifier.fromJson(Map<String, dynamic> json) {
    return PriceModifier(
      key: json['key'],
      name: json['name'],
      color: json['color'],
    );
  }
}
