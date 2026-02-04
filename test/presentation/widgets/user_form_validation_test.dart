import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testdvp/core/utils/validators.dart';


void main() {
  testWidgets('Formulario muestra error con nombre inválido',
          (tester) async {
        final controller = TextEditingController(text: '');

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: TextFormField(
                controller: controller,
                validator: Validators.name,
                autovalidateMode: AutovalidateMode.always,
              ),
            ),
          ),
        );

        await tester.pump();

        expect(find.text('Campo requerido'), findsOneWidget);
      });
}
