import 'package:flutter_test/flutter_test.dart';
import 'package:seatsio_flutter/seatsio_flutter.dart';
import 'package:seatsio_flutter/src/util/seatsio_js_bridge.dart';

void main() {
  test('registers onSelectedObjectUnavailable with the renderer', () {
    final config = SeatingChartConfig((b) => b
      ..workspaceKey = 'aWorkspaceKey'
      ..event = 'anEvent'
      ..onSelectedObjectUnavailable = (object) {});

    final callback = SeatsioJsBridge.buildCallbacksConfiguration(config).single;

    expect(callback, contains('"onSelectedObjectUnavailable": (object) =>'));
    expect(callback, contains('window.onSelectedObjectUnavailableJsChannel.postMessage'));
  });
}
