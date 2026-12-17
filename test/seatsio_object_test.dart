import 'package:flutter_test/flutter_test.dart';
import 'package:seatsio_flutter/seatsio_flutter.dart';

void main() {
  test('exposes the floor and zone of an object', () {
    final object = SeatsioObject.fromJson({'floor': 'Ground floor', 'zone': 'Finish line'});

    expect(object.floor, 'Ground floor');
    expect(object.zone, 'Finish line');
  });

  test('exposes the price modifier of an object', () {
    final object = SeatsioObject.fromJson({
      'priceModifier': {'key': 'aisle', 'name': 'Aisle seats', 'color': '#ff0000'},
    });

    final PriceModifier? priceModifier = object.priceModifier;

    expect(priceModifier?.key, 'aisle');
    expect(priceModifier?.name, 'Aisle seats');
    expect(priceModifier?.color, '#ff0000');
  });

  test('has no price modifier when the object has none', () {
    expect(SeatsioObject.fromJson({'label': 'A-1'}).priceModifier, isNull);
  });

  test('exposes the area type and label visibility of an area', () {
    final object = SeatsioObject.fromJson({'areaType': 'variableOccupancy', 'labelShown': false});

    expect(object.areaType, 'variableOccupancy');
    expect(object.labelShown, false);
  });

  test('exposes the table type of a table', () {
    final object = SeatsioObject.fromJson({'tableType': 'bookByTable'});

    expect(object.tableType, 'bookByTable');
  });

  final seatFlags = <String, bool? Function(SeatsioObject)>{
    'plusSize': (seat) => seat.plusSize,
    'hearingImpaired': (seat) => seat.hearingImpaired,
    'signLanguageInterpretation': (seat) => seat.signLanguageInterpretation,
    'cartServices': (seat) => seat.cartServices,
    'limitedLegroom': (seat) => seat.limitedLegroom,
    'aisleSeat': (seat) => seat.aisleSeat,
  };

  seatFlags.forEach((name, readFlag) {
    test('exposes $name of a seat', () {
      expect(readFlag(SeatsioObject.fromJson({name: true})), true);
    });
  });

  test('exposes whether a seat can cause vertigo', () {
    expect(SeatsioObject.fromJson({'vertigo': true}).vertigo, true);
  });
}
