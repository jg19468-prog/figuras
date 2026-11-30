import 'package:flutter/material.dart';

import 'circulo.page.dart';
import 'rectangulo.page.dart';
import 'triangulo.page.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  // Página actual del BottomNavigationBar (0 = Triángulo, 1 = Círculo, 2 = Rectángulo)
  int pagina = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El estilo del AppBar y de la barra inferior vive en app.widget.dart (tema).
      appBar: AppBar(title: Text(widget.title)),
      // SafeArea evita que la UI quede debajo del notch o la barra del sistema.
      // ConstrainedBox limita el ancho en pantallas grandes (web, tablet).
      // IndexedStack mantiene lo escrito en cada pantalla al cambiar de pestaña.
      // Tocar fuera de un campo cierra el teclado.
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => FocusScope.of(context).unfocus(),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pagina,
        onTap: (index) {
          setState(() {
            pagina = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.change_history_outlined),
            activeIcon: Icon(Icons.change_history),
            label: 'Triángulo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            activeIcon: Icon(Icons.circle),
            label: 'Círculo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rectangle_outlined),
            activeIcon: Icon(Icons.rectangle),
            label: 'Rectángulo',
          ),
        ],
      ),
    );
  }
}
