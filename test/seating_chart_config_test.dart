import 'package:flutter_test/flutter_test.dart';
import 'package:seatsio_flutter/seatsio_flutter.dart';

SeatingChartConfig aConfig(void Function(SeatingChartConfigBuilder) updates) => SeatingChartConfig((b) => b
  ..workspaceKey = 'aWorkspaceKey'
  ..event = 'anEvent'
  ..update(updates));

void main() {
  test('passes objectWithoutPricingSelectable to the renderer', () {
    final config = aConfig((b) => b.objectWithoutPricingSelectable = false);

    expect(config.toJson(), containsPair('objectWithoutPricingSelectable', false));
  });

  test('passes the legend settings to the renderer as legend', () {
    final config = aConfig((b) => b.legend.hidePricing = true);

    expect(config.toJson(), containsPair('legend', {'hidePricing': true}));
  });
}
