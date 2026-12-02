import 'package:flutter/material.dart';

import 'figuras.widgets.dart';

class TrianguloPage extends StatefulWidget {
  const TrianguloPage({super.key});

  @override
  State<TrianguloPage> createState() => _TrianguloPageState();
}

class _TrianguloPageState extends State<TrianguloPage> {
  // Controladores para recuperar los valores de los TextField
  final TextEditingController base = TextEditingController();
  final TextEditingController altura = TextEditingController();
  final TextEditingController lado1 = TextEditingController();
  final TextEditingController lado2 = TextEditingController();
  final TextEditingController lado3 = TextEditingController();

  String area = '';
  String perimetro = '';

  @override
  void dispose() {
    base.dispose();
    altura.dispose();
    lado1.dispose();
    lado2.dispose();
    lado3.dispose();
    super.dispose();
  }

  void avisar(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  void calcularArea() {
    FocusScope.of(context).unfocus();
    final b = leerNumero(base);
    final h = leerNumero(altura);

    if (b == null || h == null || b <= 0 || h <= 0) {
      setState(() {
        area = '';
      });
      avisar('Ingresa la base y la altura (números mayores que 0)');
      return;
    }

    setState(() {
      area = '${formato(b * h / 2)} u²';
    });
  }

  void calcularPerimetro() {
    FocusScope.of(context).unfocus();
    final l1 = leerNumero(lado1);
    final l2 = leerNumero(lado2);
    final l3 = leerNumero(lado3);

    if (l1 == null || l2 == null || l3 == null || l1 <= 0 || l2 <= 0 || l3 <= 0) {
      setState(() {
        perimetro = '';
      });
      avisar('Ingresa los 3 lados (números mayores que 0)');
      return;
    }

    if (l1 + l2 <= l3 || l1 + l3 <= l2 || l2 + l3 <= l1) {
      setState(() => perimetro = '');
      avisar('Los lados deben formar un triángulo válido');
      return;
    }

    setState(() {
      perimetro = '${formato(l1 + l2 + l3)} u';
    });
  }

  void limpiar() {
    FocusScope.of(context).unfocus();
    base.clear();
    altura.clear();
    lado1.clear();
    lado2.clear();
    lado3.clear();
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
              figura: Figura.triangulo,
              titulo: 'Triángulo',
              subtitulo: 'Calcula su área y su perímetro',
            ),
            const SizedBox(height: 15),
            TarjetaSeccion(
              titulo: 'Área',
              icono: Icons.square_foot,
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
                  onPressed: calcularArea,
                  icono: Icons.calculate_rounded,
                  texto: 'Calcular área',
                ),
                const SizedBox(height: 15),
                CajaResultado(etiqueta: 'Área del triángulo', valor: area),
              ],
            ),
            const SizedBox(height: 15),
            TarjetaSeccion(
              titulo: 'Perímetro',
              icono: Icons.straighten,
              children: [
                FilaAdaptable(
                  children: [
                    CampoNumero(controller: lado1, etiqueta: 'Lado 1'),
                    CampoNumero(controller: lado2, etiqueta: 'Lado 2'),
                    CampoNumero(controller: lado3, etiqueta: 'Lado 3'),
                  ],
                ),
                const SizedBox(height: 15),
                BotonPrincipal(
                  onPressed: calcularPerimetro,
                  icono: Icons.calculate_rounded,
                  texto: 'Calcular perímetro',
                ),
                const SizedBox(height: 15),
                CajaResultado(
                  etiqueta: 'Perímetro del triángulo',
                  valor: perimetro,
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
