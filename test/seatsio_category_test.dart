import 'package:flutter_test/flutter_test.dart';
import 'package:seatsio_flutter/seatsio_flutter.dart';

void main() {
  group('category key of an object', () {
    test('can be text', () {
      final object = SeatsioObject.fromJson({
        'label': 'A-1',
        'category': {'key': 'VIP'},
      });

      expect(object.category!.key, CategoryKey.fromString('VIP'));
    });

    test('can be a number', () {
      final object = SeatsioObject.fromJson({
        'label': 'A-1',
        'category': {'key': 1},
      });

      expect(object.category!.key, CategoryKey.fromInt(1));
    });

    test('can be missing', () {
      final object = SeatsioObject.fromJson({
        'label': 'A-1',
        'category': {'label': 'Balcony'},
      });

      expect(object.category!.key, isNull);
    });
  });

  test('a category writes its key to JSON as a number or text', () {
    expect(SeatsioCategory(key: CategoryKey.fromInt(1)).toJson(), {'key': 1});
    expect(SeatsioCategory(key: CategoryKey.fromString('VIP')).toJson(), {'key': 'VIP'});
  });

  test('the key of a category can be used to set its price', () {
    expect(Price.forCategory(category: CategoryKey.fromInt(1), price: 10).toJson(), {'category': 1, 'price': 10});
    expect(Price.forCategory(category: CategoryKey.fromString('VIP'), price: 10).toJson(), {'category': 'VIP', 'price': 10});
  });

  test('a category key converts to plain text', () {
    expect(CategoryKey.fromInt(1).toString(), '1');
    expect(CategoryKey.fromString('VIP').toString(), 'VIP');
  });
}
