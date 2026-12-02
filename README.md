# figuras

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
"# figuras" 

## GeoFiguras — rediseño

- Temas claro y oscuro con el botón de sol/luna en la parte superior. Al iniciar, sigue el tema del sistema; el cambio manual se conserva mientras la app está abierta.
- Navegación Material 3, tarjetas y botones actualizados.
- Diagramas vectoriales con cotas y fórmulas, sin archivos gráficos ni dependencias nuevas.
- Se conservan los cálculos de área y perímetro; se comprueba además la desigualdad triangular.

### Ejecutar

Desde la carpeta `figuras`:

```sh
flutter pub get
flutter run -d chrome
```

El ZIP original solo incluía la plataforma web. Para habilitar Android (con el SDK y un dispositivo configurados), ejecutar primero:

```sh
flutter create --platforms=android .
flutter pub get
flutter devices
flutter run
```

### Comprobaciones locales

```sh
flutter analyze
flutter test
```

Se incluyen pruebas de widgets para los cálculos y el cambio de tema. No se ejecutaron en el entorno de edición porque no dispone del SDK de Flutter.
