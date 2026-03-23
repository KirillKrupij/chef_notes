import 'package:chef_note_1516/services/value_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CHNODValueController', () {
    test('should initialize with correct value', () {
      final controller = CHNODValueController<int>(42);
      expect(controller.value, 42);
    });

    test('should update value and stream', () async {
      final controller = CHNODValueController<String>('initial');
      expect(controller.value, 'initial');

      final values = <String>[];
      final subscription = controller.streamValue.listen(values.add);

      controller.value = 'updated';
      await Future.delayed(Duration.zero);

      expect(controller.value, 'updated');
      expect(values, ['updated']);

      subscription.cancel();
    });

    test('should not emit after dispose', () async {
      final controller = CHNODValueController<int>(0);
      final values = <int>[];
      final subscription = controller.streamValue.listen(values.add);

      controller.value = 1;
      await Future.delayed(Duration.zero);

      controller.dispose();
      controller.value = 2;
      await Future.delayed(Duration.zero);

      expect(values, [1]);
      subscription.cancel();
    });

    test('should handle multiple listeners', () async {
      final controller = CHNODValueController<int>(0);
      final values1 = <int>[];
      final values2 = <int>[];

      final sub1 = controller.streamValue.listen(values1.add);
      final sub2 = controller.streamValue.listen(values2.add);

      controller.value = 10;
      await Future.delayed(Duration.zero);

      expect(values1, [10]);
      expect(values2, [10]);

      sub1.cancel();
      sub2.cancel();
    });
  });

  group('CHNODValueBuilder', () {
    test('should build with initial value', () {
      final controller = CHNODValueController<String>('test');

      // Note: CHNODValueBuilder is a widget, so we test its creation
      // In real widget tests we would use pumpWidget
      expect(() {
        CHNODValueBuilder<String>(
          controller: controller,
          builder: (context, value) => Text(value),
        );
      }, returnsNormally);
    });
  });
}
