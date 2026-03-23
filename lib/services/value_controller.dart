import 'dart:async';

import 'package:flutter/material.dart';

class CHNODValueController<T> {
  final StreamController<T> _streamController = StreamController.broadcast();

  CHNODValueController(T value) {
    _value = value;
  }

  T get value => _value;

  Stream<T> get streamValue => _streamController.stream;

  late T _value;

  set value(T newValue) {
    if (!_streamController.isClosed) {
      _streamController.add(newValue);
      _value = newValue;
    }
  }

  void dispose() {
    _streamController.close();
  }
}

typedef CHNODBuilder<T> = Widget Function(BuildContext context, T value);

class CHNODValueBuilder<T> extends StatelessWidget {
  final CHNODValueController<T> controller;
  final CHNODBuilder<T> builder;

  const CHNODValueBuilder({
    super.key,
    required this.controller,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<T>(
      stream: controller.streamValue,
      initialData: controller.value,
      builder: (context, snapshot) {
        return builder(context, snapshot.data as T);
      },
    );
  }
}
