import 'package:flutter_test/flutter_test.dart';
import 'package:seatsio_flutter/seatsio_flutter.dart';

void main() {
  group('the category key of a price', () {
    Object? keySentFor(Object category) => Price.forCategory(category: category, price: 10).toJson()['category'];

    test('is sent as a number when it is a number', () {
      expect(keySentFor(1), 1);
      expect(keySentFor('1'), 1);
    });

    test('is sent as text when it is text', () {
      expect(keySentFor('VIP'), 'VIP');
    });

    test('is sent unchanged when it is text that looks like a number', () {
      expect(keySentFor('007'), '007');
      expect(keySentFor('0x10'), '0x10');
    });
  });
}
