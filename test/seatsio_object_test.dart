import 'package:flutter_test/flutter_test.dart';
import 'package:seatsio_flutter/seatsio_flutter.dart';

void main() {
  test('exposes the floor and zone of an object', () {
    final object = SeatsioObject.fromJson({'floor': 'Ground floor', 'zone': 'Finish line'});

    expect(object.floor, 'Ground floor');
    expect(object.zone, 'Finish line');
  });
}
