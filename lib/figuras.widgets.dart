import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Convierte el texto de un TextField en número (acepta coma o punto).
/// Devuelve null si está vacío o no es un número válido.
double? leerNumero(TextEditingController controller) {
  return double.tryParse(controller.text.trim().replaceAll(',', '.'));
}

/// Todos los resultados se muestran con 2 decimales.
String formato(double valor) {
  return valor.toStringAsFixed(2);
}

/// Figuras que se dibujan en el encabezado de cada pantalla.
enum Figura { triangulo, circulo, rectangulo }

/// Banner superior de cada pantalla (dibujo de la figura + nombre).
class EncabezadoFigura extends StatelessWidget {
  const EncabezadoFigura({
    super.key,
    required this.figura,
    required this.titulo,
    required this.subtitulo,
  });

  final Figura figura;
  final String titulo;
  final String subtitulo;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final textos = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colores.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 76,
            height: 76,
            child: CustomPaint(
              painter: _DibujoFigura(
                figura: figura,
                trazo: colores.onPrimary,
                relleno: Color.lerp(colores.primary, colores.onPrimary, 0.22)!,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: textos.headlineSmall?.copyWith(
                    color: colores.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitulo,
                  style: textos.bodyMedium?.copyWith(color: colores.onPrimary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Dibuja el triángulo (con su altura), el círculo (con su radio)
/// o el rectángulo (con su ángulo recto).
class _DibujoFigura extends CustomPainter {
  _DibujoFigura({
    required this.figura,
    required this.trazo,
    required this.relleno,
  });

  final Figura figura;
  final Color trazo;
  final Color relleno;

  void _guiones(Canvas canvas, Offset a, Offset b, Paint pincel) {
    const tramo = 5.0;
    final largo = (b - a).distance;
    final direccion = (b - a) / largo;
    for (double d = 0; d < largo; d += tramo * 2) {
      canvas.drawLine(
        a + direccion * d,
        a + direccion * math.min(d + tramo, largo),
        pincel,
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final linea = Paint()
      ..color = trazo
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final auxiliar = Paint()
      ..color = trazo
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    final fondo = Paint()
      ..color = relleno
      ..style = PaintingStyle.fill;

    if (figura == Figura.triangulo) {
      final a = Offset(w * 0.04, h * 0.90);
      final b = Offset(w * 0.96, h * 0.90);
      final c = Offset(w * 0.62, h * 0.10);
      final pie = Offset(c.dx, a.dy);
      final contorno = Path()
        ..moveTo(a.dx, a.dy)
        ..lineTo(b.dx, b.dy)
        ..lineTo(c.dx, c.dy)
        ..close();
      canvas.drawPath(contorno, fondo);
      canvas.drawPath(contorno, linea);
      _guiones(canvas, c, pie, auxiliar);
      // Marca de ángulo recto entre la altura y la base.
      canvas.drawPath(
        Path()
          ..moveTo(pie.dx - 7, pie.dy)
          ..lineTo(pie.dx - 7, pie.dy - 7)
          ..lineTo(pie.dx, pie.dy - 7),
        auxiliar,
      );
    } else if (figura == Figura.rectangulo) {
      final rectangulo = Rect.fromLTRB(w * 0.04, h * 0.20, w * 0.96, h * 0.80);
      canvas.drawRect(rectangulo, fondo);
      canvas.drawRect(rectangulo, linea);
      // Marca de ángulo recto en una esquina.
      canvas.drawPath(
        Path()
          ..moveTo(rectangulo.left + 8, rectangulo.bottom)
          ..lineTo(rectangulo.left + 8, rectangulo.bottom - 8)
          ..lineTo(rectangulo.left, rectangulo.bottom - 8),
        auxiliar,
      );
    } else {
      final centro = Offset(w / 2, h / 2);
      final r = math.min(w, h) * 0.46;
      final extremo =
          centro + Offset(math.cos(-math.pi / 6), math.sin(-math.pi / 6)) * r;
      canvas.drawCircle(centro, r, fondo);
      canvas.drawCircle(centro, r, linea);
      canvas.drawLine(centro, extremo, auxiliar);
      canvas.drawCircle(centro, 3, Paint()..color = trazo);
    }
  }

  @override
  bool shouldRepaint(_DibujoFigura old) {
    return old.figura != figura || old.trazo != trazo || old.relleno != relleno;
  }
}

/// Tarjeta con título e icono que agrupa campos, botón y resultado.
class TarjetaSeccion extends StatelessWidget {
  const TarjetaSeccion({
    super.key,
    required this.titulo,
    required this.icono,
    required this.children,
  });

  final String titulo;
  final IconData icono;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colores.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colores.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icono, color: colores.primary),
                const SizedBox(width: 8),
                Text(
                  titulo,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// TextField numérico: solo acepta dígitos, punto y coma. El estilo viene del tema.
class CampoNumero extends StatelessWidget {
  const CampoNumero({
    super.key,
    required this.controller,
    required this.etiqueta,
    this.icono,
  });

  final TextEditingController controller;
  final String etiqueta;
  final IconData? icono;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.done,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
      decoration: InputDecoration(
        labelText: etiqueta,
        prefixIcon: icono == null ? null : Icon(icono),
      ),
    );
  }
}

/// Caja de resultado: vacía muestra un guion; al calcular cambia de color
/// y el valor aparece con una pequeña animación.
class CajaResultado extends StatelessWidget {
  const CajaResultado({super.key, required this.etiqueta, required this.valor});

  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final textos = Theme.of(context).textTheme;
    final tiene = valor.isNotEmpty;
    final fondoVacio = Color.lerp(colores.surface, colores.onSurface, 0.08)!;
    final textoColor =
        tiene ? colores.onPrimaryContainer : colores.onSurfaceVariant;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tiene ? colores.primaryContainer : fondoVacio,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            etiqueta,
            style: textos.labelMedium?.copyWith(color: textoColor),
          ),
          const SizedBox(height: 4),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            layoutBuilder: (actual, anteriores) => Stack(
              alignment: Alignment.centerLeft,
              children: [...anteriores, if (actual != null) actual],
            ),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: animation,
                alignment: Alignment.centerLeft,
                child: child,
              ),
            ),
            child: FittedBox(
              key: ValueKey(valor),
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                tiene ? valor : '—',
                style: textos.headlineSmall?.copyWith(
                  color: textoColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
