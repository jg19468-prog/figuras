import 'package:flutter/material.dart';

import 'app.home.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final esquema = ColorScheme.fromSeed(
      seedColor: Color.fromARGB(255, 2, 248, 35),
    );
    final radio = BorderRadius.circular(12);
    // Fondo suave: la superficie mezclada con un 5% del color principal.
    final fondo = Color.lerp(esquema.surface, esquema.primary, 0.05)!;

    return MaterialApp(
      title: 'Figuras geométricas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: esquema,
        scaffoldBackgroundColor: fondo,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: fondo,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: esquema.primary,
          ),
        ),
        // Todos los TextField heredan este estilo.
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: fondo,
          border: OutlineInputBorder(
            borderRadius: radio,
            borderSide: BorderSide(color: esquema.outlineVariant),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: radio,
            borderSide: BorderSide(color: esquema.outlineVariant),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: radio,
            borderSide: BorderSide(color: esquema.primary, width: 2),
          ),
        ),
        // Botones de ancho completo, altos y con la misma forma que los campos.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: esquema.primary,
            foregroundColor: esquema.onPrimary,
            elevation: 0,
            textStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(borderRadius: radio),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            foregroundColor: esquema.primary,
            side: BorderSide(color: esquema.outlineVariant),
            textStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(borderRadius: radio),
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          type: BottomNavigationBarType.fixed,
          backgroundColor: esquema.surface,
          selectedItemColor: esquema.primary,
          unselectedItemColor: esquema.onSurfaceVariant,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
          elevation: 12,
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: radio),
        ),
      ),
      home: const AppHome(title: 'Figuras geométricas'),
    );
  }
}
