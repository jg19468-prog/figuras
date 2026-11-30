import 'package:flutter/material.dart';

import 'figuras.widgets.dart';

class RectanguloPage extends StatefulWidget {
  const RectanguloPage({super.key});

  @override
  State<RectanguloPage> createState() => _RectanguloPageState();
}

class _RectanguloPageState extends State<RectanguloPage> {
  final TextEditingController base = TextEditingController();
  final TextEditingController altura = TextEditingController();

  String area = '';
  String perimetro = '';

  @override
  void dispose() {
    base.dispose();
    altura.dispose();
    super.dispose();
  }

  void calcular() {
    final b = leerNumero(base);
    final h = leerNumero(altura);

    if (b == null || h == null || b <= 0 || h <= 0) {
      setState(() {
        area = '';
        perimetro = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresa la base y la altura (números mayores que 0)'),
        ),
      );
      return;
    }

    setState(() {
      area = '${formato(b * h)} u²';
      perimetro = '${formato(2 * (b + h))} u';
    });
  }

  void limpiar() {
    base.clear();
    altura.clear();
    setState(() {
      area = '';
      perimetro = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const EncabezadoFigura(
              figura: Figura.rectangulo,
              titulo: 'Rectángulo',
              subtitulo: 'Calcula su área y su perímetro',
            ),
            const SizedBox(height: 15),
            TarjetaSeccion(
              titulo: 'Datos del rectángulo',
              icono: Icons.straighten,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CampoNumero(controller: base, etiqueta: 'Base (b)'),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CampoNumero(
                        controller: altura,
                        etiqueta: 'Altura (h)',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                ElevatedButton.icon(
                  onPressed: calcular,
                  icon: const Icon(Icons.calculate),
                  label: const Text('Calcular área y perímetro'),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: CajaResultado(
                        etiqueta: 'Área del rectángulo',
                        valor: area,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CajaResultado(
                        etiqueta: 'Perímetro del rectángulo',
                        valor: perimetro,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 15),
            OutlinedButton.icon(
              onPressed: limpiar,
              icon: const Icon(Icons.refresh),
              label: const Text('Limpiar campos'),
            ),
          ],
        ),
      ),
    );
  }
}
