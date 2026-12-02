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
    FocusScope.of(context).unfocus();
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
    FocusScope.of(context).unfocus();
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
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: SingleChildScrollView(
        primary: false,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                FilaAdaptable(
                  children: [
                    CampoNumero(controller: base, etiqueta: 'Base (b)'),
                    CampoNumero(
                        controller: altura,
                        etiqueta: 'Altura (h)',
                      ),
                  ],
                ),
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
                        etiqueta: 'Área del rectángulo',
                        valor: area,
                      ),
                    CajaResultado(
                        etiqueta: 'Perímetro del rectángulo',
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
