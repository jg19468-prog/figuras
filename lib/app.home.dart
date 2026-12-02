import 'package:flutter/material.dart';

import 'circulo.page.dart';
import 'figuras.widgets.dart';
import 'rectangulo.page.dart';
import 'triangulo.page.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title, required this.cambiarTema});

  final String title;
  final ValueChanged<bool> cambiarTema;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int pagina = 0;

  static const _items = [
    _NavItem(
      label: 'Triángulo',
      figura: Figura.triangulo,
      icon: Icons.change_history_outlined,
      selectedIcon: Icons.change_history_rounded,
    ),
    _NavItem(
      label: 'Círculo',
      figura: Figura.circulo,
      icon: Icons.circle_outlined,
      selectedIcon: Icons.circle,
    ),
    _NavItem(
      label: 'Rectángulo',
      figura: Figura.rectangulo,
      icon: Icons.rectangle_outlined,
      selectedIcon: Icons.rectangle,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final oscuro = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 18,
        title: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colores.primaryContainer,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(Icons.interests_rounded, color: colores.onPrimaryContainer),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GeoFiguras',
                    semanticsLabel: widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.7,
                    ),
                  ),
                  Text(
                    'Calculadora geométrica',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colores.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colores.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: colores.outlineVariant),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: IconButton(
                tooltip: oscuro ? 'Activar tema claro' : 'Activar tema oscuro',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: colores.onSurface,
                  minimumSize: const Size(50, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () => widget.cambiarTema(!oscuro),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: Icon(
                    oscuro ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    key: ValueKey(oscuro),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => FocusScope.of(context).unfocus(),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: IndexedStack(
                index: pagina,
                children: const [
                  TrianguloPage(),
                  CirculoPage(),
                  RectanguloPage(),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        minimum: const EdgeInsets.fromLTRB(16, 6, 16, 16),
        child: _BarraNavegacionFiguras(
          indiceActual: pagina,
          items: _items,
          onTap: (index) {
            FocusScope.of(context).unfocus();
            setState(() => pagina = index);
          },
        ),
      ),
    );
  }
}

class _BarraNavegacionFiguras extends StatelessWidget {
  const _BarraNavegacionFiguras({
    required this.indiceActual,
    required this.items,
    required this.onTap,
  });

  final int indiceActual;
  final List<_NavItem> items;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final bool compacto = MediaQuery.of(context).size.width < 470;

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colores.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: colores.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: _BotonNavegacionFigura(
                key: ValueKey('nav-$i'),
                item: items[i],
                activo: i == indiceActual,
                compacto: compacto,
                onTap: () => onTap(i),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BotonNavegacionFigura extends StatelessWidget {
  const _BotonNavegacionFigura({
    super.key,
    required this.item,
    required this.activo,
    required this.compacto,
    required this.onTap,
  });

  final _NavItem item;
  final bool activo;
  final bool compacto;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final Color acento = item.figura.inicio;
    final Color borde = activo ? Colors.transparent : colores.outlineVariant.withOpacity(0.7);
    final Color icono = activo ? Colors.white : colores.onSurfaceVariant;
    final Color texto = activo ? Colors.white : colores.onSurfaceVariant;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: AnimatedContainer(
          key: ValueKey('nav-fondo-${item.figura.name}'),
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(
            horizontal: compacto ? 10 : 14,
            vertical: compacto ? 10 : 12,
          ),
          decoration: BoxDecoration(
            gradient: activo ? item.figura.degradado : null,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: borde),
            boxShadow: activo
                ? [
                    BoxShadow(
                      color: acento.withOpacity(0.30),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ]
                : null,
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: compacto
                ? Column(
                    key: ValueKey('compacto-${item.label}-$activo'),
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _BurbujaIcono(icono: activo ? item.selectedIcon : item.icon, color: icono, activo: activo),
                      const SizedBox(height: 8),
                      Text(
                        item.label,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: texto,
                          fontSize: 11.5,
                          fontWeight: activo ? FontWeight.w800 : FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                : Row(
                    key: ValueKey('regular-${item.label}-$activo'),
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _BurbujaIcono(icono: activo ? item.selectedIcon : item.icon, color: icono, activo: activo),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: texto,
                            fontSize: 13,
                            fontWeight: activo ? FontWeight.w800 : FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _BurbujaIcono extends StatelessWidget {
  const _BurbujaIcono({
    required this.icono,
    required this.color,
    required this.activo,
  });

  final IconData icono;
  final Color color;
  final bool activo;

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: activo ? Colors.white.withOpacity(0.16) : colores.surfaceVariant.withOpacity(0.55),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icono, color: color, size: 20),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.label,
    required this.figura,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final Figura figura;
  final IconData icon;
  final IconData selectedIcon;
}
