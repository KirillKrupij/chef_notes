// Базовый тест виджета для приложения Chef Note.
//
// Для взаимодействия с виджетом в тесте используйте WidgetTester
// из пакета flutter_test. Например, можно отправлять нажатия и жесты прокрутки.
// Также можно использовать WidgetTester для поиска дочерних виджетов в дереве виджетов,
// чтения текста и проверки значений свойств виджетов.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:chef_note_1516/main.dart';

void main() {
  testWidgets('Приложение запускается без ошибок', (WidgetTester tester) async {
    // Создаем приложение и запускаем кадр.
    await tester.pumpWidget(const MyApp());

    // Даем время для инициализации.
    await tester.pump();

    // Проверяем, что MaterialApp присутствует (может быть несколько из-за вложенности).
    expect(find.byType(MaterialApp), findsAtLeast(1));
  });
}
