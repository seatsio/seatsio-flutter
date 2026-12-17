import 'package:flutter_test/flutter_test.dart';
import 'package:seatsio_flutter/seatsio_flutter.dart';

void main() {
  test('passes hideUnavailableLegendItem to the renderer', () {
    final legend = LegendConfig((b) => b.hideUnavailableLegendItem = true);

    expect(legend.toJson(), {'hideUnavailableLegendItem': true});
  });
}
