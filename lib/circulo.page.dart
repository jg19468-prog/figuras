import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'figuras.widgets.dart';

class CirculoPage extends StatefulWidget {
  const CirculoPage({super.key});

  @override
  State<CirculoPage> createState() => _CirculoPageState();
}

class _CirculoPageState extends State<CirculoPage> {
  final TextEditingController radio = TextEditingController();

  String area = '';
  String perimetro = '';

  @override
  void dispose() {
    radio.dispose();
    super.dispose();
  }

  void calcular() {
    FocusScope.of(context).unfocus();
    final r = leerNumero(radio);

    if (r == null || r <= 0) {
      setState(() {
        area = '';
        perimetro = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa el radio (número mayor que 0)')),
      );
      return;
    }

    setState(() {
      area = '${formato(math.pi * r * r)} u²';
      perimetro = '${formato(2 * math.pi * r)} u';
    });
  }

  void limpiar() {
    FocusScope.of(context).unfocus();
    radio.clear();
    setState(() {
      area = '';
      perimetro = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: SingleChildScrollView(
        primary: false,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const EncabezadoFigura(
              figura: Figura.circulo,
              titulo: 'Círculo',
              subtitulo: 'Calcula su área y su perímetro',
            ),
            const SizedBox(height: 15),
            TarjetaSeccion(
              titulo: 'Datos del círculo',
              icono: Icons.straighten,
              children: [
                CampoNumero(controller: radio, etiqueta: 'Radio (r)'),
                const SizedBox(height: 15),
                BotonPrincipal(
                  onPressed: calcular,
                  icono: Icons.calculate_rounded,
                  texto: 'Calcular área y perímetro',
                ),
                const SizedBox(height: 15),
                FilaAdaptable(
                  anchoMinimo: 145,
                  children: [
                    CajaResultado(
                        etiqueta: 'Área del círculo',
                        valor: area,
                      ),
                    CajaResultado(
                        etiqueta: 'Perímetro (circunferencia)',
                        valor: perimetro,
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            BotonSecundario(
              onPressed: limpiar,
              icono: Icons.restart_alt_rounded,
              texto: 'Limpiar campos',
            ),
          ],
        ),
      ),
    );
  }
}
