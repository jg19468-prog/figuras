import 'package:figuras/app.widget.dart';
import 'package:figuras/figuras.widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> iniciar(WidgetTester tester) async {
  await tester.binding.setSurfaceSize(const Size(420, 1000));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(const AppWidget());
  await tester.pumpAndSettle();
}

Future<void> pulsar(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('La navegación usa los colores de cada figura', (tester) async {
    await iniciar(tester);
    for (var i = 0; i < Figura.values.length; i++) {
      await pulsar(tester, find.byKey(ValueKey('nav-$i')));
      for (final figura in Figura.values) {
        final fondo = tester.widget<AnimatedContainer>(
          find.byKey(ValueKey('nav-fondo-${figura.name}')),
        );
        final degradado = (fondo.decoration as BoxDecoration).gradient;
        expect(degradado, figura.index == i ? figura.degradado : isNull);
      }
    }
  });

  testWidgets('Cambia de tema y conserva la pestaña y los datos', (tester) async {
    await iniciar(tester);
    await pulsar(tester, find.byKey(const ValueKey('nav-1')));
    await tester.enterText(find.byType(TextField), '5');
    await tester.pumpAndSettle();
    final antes = Theme.of(tester.element(find.byType(Scaffold))).brightness;
    await pulsar(tester, find.byTooltip(antes == Brightness.dark ? 'Activar tema claro' : 'Activar tema oscuro'));
    final despues = Theme.of(tester.element(find.byType(Scaffold))).brightness;
    expect(despues, isNot(antes));
    expect(find.text('5'), findsOneWidget);
    expect(find.text('Datos del círculo'), findsOneWidget);
  });

  testWidgets('Círculo: calcula y limpia', (tester) async {
    await iniciar(tester);
    await pulsar(tester, find.byKey(const ValueKey('nav-1')));
    await tester.enterText(find.byType(TextField), '5');
    await pulsar(tester, find.text('Calcular área y perímetro'));
    expect(find.text('78.54 u²'), findsOneWidget);
    expect(find.text('31.42 u'), findsOneWidget);
    await pulsar(tester, find.text('Limpiar campos'));
    expect(find.text('78.54 u²'), findsNothing);
  });

  testWidgets('Rectángulo: calcula área y perímetro', (tester) async {
    await iniciar(tester);
    await pulsar(tester, find.byKey(const ValueKey('nav-2')));
    await tester.enterText(find.byType(TextField).at(0), '6');
    await tester.enterText(find.byType(TextField).at(1), '4');
    await pulsar(tester, find.text('Calcular área y perímetro'));
    expect(find.text('24.00 u²'), findsOneWidget);
    expect(find.text('20.00 u'), findsOneWidget);
  });

  testWidgets('Triángulo: área y perímetro por separado', (tester) async {
    await iniciar(tester);
    final campos = find.byType(TextField);
    await tester.enterText(campos.at(0), '4');
    await tester.enterText(campos.at(1), '3');
    await pulsar(tester, find.text('Calcular área'));
    expect(find.text('6.00 u²'), findsOneWidget);
    for (var i = 0; i < 3; i++) {
      await tester.ensureVisible(campos.at(i + 2));
      await tester.enterText(campos.at(i + 2), '${i + 3}');
    }
    await pulsar(tester, find.text('Calcular perímetro'));
    expect(find.text('12.00 u'), findsOneWidget);
  });
}
