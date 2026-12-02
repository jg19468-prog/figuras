import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

double? leerNumero(TextEditingController controller) {
  final numero = double.tryParse(controller.text.trim().replaceAll(',', '.'));
  return numero != null && numero.isFinite ? numero : null;
}

String formato(double valor) => valor.toStringAsFixed(2);

enum Figura { triangulo, circulo, rectangulo }

/// Paleta compartida entre el encabezado y la navegación.
extension PaletaFigura on Figura {
  Color get inicio => switch (this) {
    Figura.triangulo => const Color(0xFF5142B4),
    Figura.circulo => const Color(0xFF087B78),
    Figura.rectangulo => const Color(0xFF9D4E20),
  };

  Color get fin => switch (this) {
    Figura.triangulo => const Color(0xFF33257E),
    Figura.circulo => const Color(0xFF064B57),
    Figura.rectangulo => const Color(0xFF713316),
  };

  LinearGradient get degradado => LinearGradient(
    colors: [inicio, fin],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class EncabezadoFigura extends StatelessWidget {
  const EncabezadoFigura({super.key, required this.figura, required this.titulo, required this.subtitulo});

  final Figura figura;
  final String titulo;
  final String subtitulo;

  @override
  Widget build(BuildContext context) {
    final textos = Theme.of(context).textTheme;
    final (formulaArea, formulaPerimetro, numero) = switch (figura) {
      Figura.triangulo => ('A = (b × h) / 2', 'P = a + b + c', '01'),
      Figura.circulo => ('A = πr²', 'P = 2πr', '02'),
      Figura.rectangulo => ('A = b × h', 'P = 2(b + h)', '03'),
    };
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: figura.degradado,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [BoxShadow(color: figura.inicio.withOpacity(0.20), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text('GEOMETRÍA PLANA  /  $numero', style: const TextStyle(color: Color(0xFFEAE6FF), fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.5))),
              const Icon(Icons.auto_awesome_outlined, size: 19, color: Colors.white70),
            ],
          ),
          const SizedBox(height: 10),
          Text(titulo, style: textos.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: -1)),
          const SizedBox(height: 3),
          Text(subtitulo, style: textos.bodyMedium?.copyWith(color: Colors.white.withOpacity(0.88))),
          const SizedBox(height: 16),
          Semantics(
            image: true,
            label: 'Diagrama de $titulo con sus medidas',
            child: Container(
              width: double.infinity,
              height: 174,
              decoration: BoxDecoration(color: Colors.black.withOpacity(0.12), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withOpacity(0.15))),
              child: CustomPaint(painter: _DibujoFigura(figura)),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final formula in [formulaArea, formulaPerimetro])
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.13), borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.white.withOpacity(0.14))),
                child: Text(formula, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
              ),
          ]),
        ],
      ),
    );
  }
}

/// Dibujo vectorial, escalable y con cotas geométricas.
class _DibujoFigura extends CustomPainter {
  const _DibujoFigura(this.figura);
  final Figura figura;

  void _texto(Canvas canvas, String texto, Offset punto) {
    final tp = TextPainter(
      text: TextSpan(text: texto, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, punto - Offset(tp.width / 2, tp.height / 2));
  }

  void _guiones(Canvas canvas, Offset a, Offset b, Paint p) {
    final largo = (b - a).distance;
    if (largo == 0) return;
    final dir = (b - a) / largo;
    for (double d = 0; d < largo; d += 10) {
      canvas.drawLine(a + dir * d, a + dir * math.min(d + 5, largo), p);
    }
  }

  void _cota(Canvas canvas, Offset a, Offset b, Paint p) {
    canvas.drawLine(a, b, p);
    final d = (b - a) / (b - a).distance;
    final n = Offset(-d.dy, d.dx) * 4;
    canvas.drawLine(a - n, a + n, p);
    canvas.drawLine(b - n, b + n, p);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    // Coordenadas lógicas: se conserva la proporción en móviles y web.
    final escala = math.min(size.width / 280, size.height / 174);
    final rejilla = Paint()..color = Colors.white.withOpacity(0.08)..strokeWidth = 0.7;
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(18)));
    for (double x = size.width / 2 % 19; x < size.width; x += 19) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), rejilla);
    }
    for (double y = size.height / 2 % 19; y < size.height; y += 19) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), rejilla);
    }
    canvas.translate((size.width - 280 * escala) / 2, (size.height - 174 * escala) / 2);
    canvas.scale(escala);
    final contorno = Paint()..color = const Color(0xFFF9F7FF)..style = PaintingStyle.stroke..strokeWidth = 2.6..strokeJoin = StrokeJoin.round..strokeCap = StrokeCap.round;
    final auxiliar = Paint()..color = const Color(0xFFDFDBFF)..style = PaintingStyle.stroke..strokeWidth = 1.3..strokeCap = StrokeCap.round;
    final puntos = Paint()..color = Colors.white;
    final relleno = Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white.withOpacity(0.34), Colors.white.withOpacity(0.05)]).createShader(const Rect.fromLTWH(45, 18, 190, 125));
    if (figura == Figura.triangulo) {
      const a = Offset(55, 133), b = Offset(225, 133), c = Offset(157, 22), pie = Offset(157, 133);
      final path = Path()..moveTo(a.dx, a.dy)..lineTo(b.dx, b.dy)..lineTo(c.dx, c.dy)..close();
      canvas.drawPath(path, relleno);
      canvas.drawPath(path, contorno);
      _guiones(canvas, c, pie, auxiliar);
      canvas.drawPath(Path()..moveTo(145, 133)..lineTo(145, 121)..lineTo(157, 121), auxiliar);
      _cota(canvas, const Offset(55, 149), const Offset(225, 149), auxiliar);
      _texto(canvas, 'b', const Offset(140, 162));
      _texto(canvas, 'h', const Offset(169, 81));
      _texto(canvas, 'a', const Offset(94, 70));
      _texto(canvas, 'c', const Offset(201, 70));
      for (final p in [a, b, c]) { canvas.drawCircle(p, 3.2, puntos); }
    } else if (figura == Figura.circulo) {
      const centro = Offset(140, 86);
      const radio = 62.0;
      final extremo = centro + Offset(math.cos(-math.pi / 6), math.sin(-math.pi / 6)) * radio;
      canvas.drawCircle(centro, radio, relleno);
      canvas.drawCircle(centro, radio, contorno);
      _guiones(canvas, const Offset(78, 86), const Offset(202, 86), auxiliar);
      canvas.drawLine(centro, extremo, contorno);
      canvas.drawCircle(centro, 4, puntos);
      canvas.drawCircle(extremo, 3, puntos);
      _texto(canvas, 'r', const Offset(161, 60));
      _texto(canvas, 'O', const Offset(128, 101));
    } else {
      const rect = Rect.fromLTRB(55, 32, 215, 132);
      canvas.drawRect(rect, relleno);
      canvas.drawRect(rect, contorno);
      canvas.drawPath(Path()..moveTo(67, 132)..lineTo(67, 120)..lineTo(55, 120), auxiliar);
      _cota(canvas, const Offset(55, 148), const Offset(215, 148), auxiliar);
      _cota(canvas, const Offset(232, 32), const Offset(232, 132), auxiliar);
      _texto(canvas, 'b', const Offset(135, 161));
      _texto(canvas, 'h', const Offset(246, 82));
      for (final p in [rect.topLeft, rect.topRight, rect.bottomLeft, rect.bottomRight]) { canvas.drawCircle(p, 3.2, puntos); }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_DibujoFigura oldDelegate) => oldDelegate.figura != figura;
}

class TarjetaSeccion extends StatelessWidget {
  const TarjetaSeccion({super.key, required this.titulo, required this.icono, required this.children});
  final String titulo;
  final IconData icono;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colores.surface,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: colores.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: colores.primaryContainer, borderRadius: BorderRadius.circular(13)),
              child: Icon(icono, color: colores.onPrimaryContainer, size: 21),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(titulo, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
  }
}

/// Mantiene campos y resultados en fila cuando hay espacio suficiente.
class FilaAdaptable extends StatelessWidget {
  const FilaAdaptable({super.key, required this.children, this.anchoMinimo = 108});
  final List<Widget> children;
  final double anchoMinimo;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final escala = MediaQuery.textScaleFactorOf(context).clamp(1.0, 2.0);
    if (constraints.maxWidth < anchoMinimo * escala * children.length + 10 * (children.length - 1)) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < children.length; i++) ...[if (i > 0) const SizedBox(height: 10), children[i]],
      ]);
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < children.length; i++) ...[if (i > 0) const SizedBox(width: 10), Expanded(child: children[i])],
    ]);
  });
}

class CampoNumero extends StatelessWidget {
  const CampoNumero({super.key, required this.controller, required this.etiqueta, this.icono});
  final TextEditingController controller;
  final String etiqueta;
  final IconData? icono;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    textInputAction: TextInputAction.done,
    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
    decoration: InputDecoration(labelText: etiqueta, hintText: '0.00', prefixIcon: icono == null ? null : Icon(icono)),
    style: const TextStyle(fontWeight: FontWeight.w600),
  );
}

class CajaResultado extends StatelessWidget {
  const CajaResultado({super.key, required this.etiqueta, required this.valor});
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final tiene = valor.isNotEmpty;
    final textoColor = tiene ? colores.onPrimaryContainer : colores.onSurfaceVariant;
    return Semantics(
      liveRegion: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: tiene ? colores.primaryContainer : Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: tiene ? colores.primary.withOpacity(0.3) : colores.outlineVariant),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(tiene ? Icons.check_circle_outline_rounded : Icons.functions_rounded, color: textoColor, size: 17),
            const SizedBox(width: 6),
            Expanded(child: Text(etiqueta, style: TextStyle(color: textoColor, fontSize: 12, fontWeight: FontWeight.w600))),
          ]),
          const SizedBox(height: 9),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: Align(
              key: ValueKey(valor), alignment: Alignment.centerLeft,
              child: Text(tiene ? valor : '—', style: TextStyle(fontSize: 24, color: textoColor, fontWeight: FontWeight.w800, letterSpacing: -0.6)),
            ),
          ),
          const SizedBox(height: 3),
          Text(tiene ? 'Resultado calculado' : 'Pendiente de cálculo', style: TextStyle(color: textoColor, fontSize: 11)),
        ]),
      ),
    );
  }
}


class BotonPrincipal extends StatelessWidget {
  const BotonPrincipal({
    super.key,
    required this.texto,
    required this.icono,
    required this.onPressed,
  });

  final String texto;
  final IconData icono;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colores.primary, colores.primary.withOpacity(0.82)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: colores.primary.withOpacity(0.28),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icono, size: 20),
        label: Text(texto),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 56),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: colores.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          textStyle: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
    );
  }
}

class BotonSecundario extends StatelessWidget {
  const BotonSecundario({
    super.key,
    required this.texto,
    required this.icono,
    required this.onPressed,
  });

  final String texto;
  final IconData icono;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icono, size: 20),
      label: Text(texto),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 54),
        foregroundColor: colores.onSurface,
        side: BorderSide(color: colores.outlineVariant),
        backgroundColor: colores.surface,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}
