import 'package:flutter/material.dart';

import 'app.home.dart';

class AppWidget extends StatefulWidget {
  const AppWidget({super.key});

  @override
  State<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends State<AppWidget> {
  ThemeMode modo = ThemeMode.system;

  ThemeData tema(Brightness brillo) {
    final oscuro = brillo == Brightness.dark;
    final esquema = ColorScheme.fromSeed(
      seedColor: const Color(0xFF6554D9),
      brightness: brillo,
    ).copyWith(
      surface: oscuro ? const Color(0xFF191D2B) : Colors.white,
    );
    final fondo = oscuro ? const Color(0xFF10131F) : const Color(0xFFF3F4FA);
    final radio = BorderRadius.circular(16);
    final base = ThemeData(useMaterial3: true, colorScheme: esquema);
    return base.copyWith(
      scaffoldBackgroundColor: fondo,
      appBarTheme: AppBarTheme(
        backgroundColor: fondo,
        foregroundColor: esquema.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 76,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fondo,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 19),
        border: OutlineInputBorder(borderRadius: radio, borderSide: BorderSide(color: esquema.outlineVariant)),
        enabledBorder: OutlineInputBorder(borderRadius: radio, borderSide: BorderSide(color: esquema.outlineVariant)),
        focusedBorder: OutlineInputBorder(borderRadius: radio, borderSide: BorderSide(color: esquema.primary, width: 2)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(0, 54),
          backgroundColor: esquema.primary,
          foregroundColor: esquema.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(borderRadius: radio),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 52),
          foregroundColor: esquema.onSurface,
          side: BorderSide(color: esquema.outlineVariant),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(borderRadius: radio),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: esquema.surface,
        indicatorColor: esquema.primaryContainer,
        elevation: 0,
        height: 74,
        labelTextStyle: MaterialStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radio),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Figuras geométricas',
      debugShowCheckedModeBanner: false,
      theme: tema(Brightness.light),
      darkTheme: tema(Brightness.dark),
      themeMode: modo,
      themeAnimationDuration: const Duration(milliseconds: 280),
      home: AppHome(
        title: 'Figuras geométricas',
        cambiarTema: (oscuro) => setState(() {
          modo = oscuro ? ThemeMode.dark : ThemeMode.light;
        }),
      ),
    );
  }
}
