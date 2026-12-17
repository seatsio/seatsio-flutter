import 'package:built_value/serializer.dart';

import '../util/serializers.dart';
import 'category_key.dart';

class SeatsioCategory {
  final bool? accessible;
  final String? color;
  final CategoryKey? key;
  final String? label;
  final PricingInfo? pricing;
  final bool? hasSelectableObjects;

  SeatsioCategory({
    this.accessible,
    this.color,
    this.key,
    this.label,
    this.pricing,
    this.hasSelectableObjects,
  });

  factory SeatsioCategory.fromJson(Map<String, dynamic> json) {
    return SeatsioCategory(
      accessible: json['accessible'] as bool?,
      color: json['color'] as String?,
      key: json['key'] != null ? CategoryKey.from(json['key']) : null,
      label: json['label'] as String?,
      pricing: json['pricing'] != null ? PricingInfo.fromJson(json['pricing']) : null,
      hasSelectableObjects: json['hasSelectableObjects'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (accessible != null) 'accessible': accessible,
      if (color != null) 'color': color,
      if (key != null) 'key': serializers.serialize(key, specifiedType: const FullType(CategoryKey)),
      if (label != null) 'label': label,
      if (pricing != null) 'pricing': pricing!.toJson(),
      if (hasSelectableObjects != null) 'hasSelectableObjects': hasSelectableObjects,
    };
  }
}

class PricingInfo {
  final double? price;
  final String? formattedPrice;

  PricingInfo({this.price, this.formattedPrice});

  factory PricingInfo.fromJson(Map<String, dynamic> json) {
    final dynamic rawFormatted = json['formattedPrice'];
    return PricingInfo(
      price: (json['price'] as num?)?.toDouble(),
      formattedPrice: rawFormatted == null ? null : rawFormatted.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (price != null) 'price': price,
      if (formattedPrice != null) 'formattedPrice': formattedPrice,
    };
  }
}
