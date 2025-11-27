import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Asegúrate de que este import coincida con el nombre de tu carpeta
import 'package:evaluacion_api_json_jonny_leon/main.dart';

void main() {
  testWidgets('Prueba de arranque de la app', (WidgetTester tester) async {
    // 1. Construir nuestra aplicación (Usamos 'MiAplicacion' que es el nombre nuevo)
    await tester.pumpWidget(const MiAplicacion());

    // 2. Verificar que el título con tu nombre aparece en la barra de arriba
    // Esto confirma que la app inició bien
    expect(find.text('Evaluación: Jonny Leon'), findsOneWidget);
    
    // 3. Verificar que aparece el indicador de carga al inicio
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}