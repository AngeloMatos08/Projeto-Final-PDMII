import 'package:flutter/material.dart';
import 'screens/celestial_catalog_screen.dart';

void main() {
  runApp(const AstroCatalogApp());
}

class AstroCatalogApp extends StatelessWidget {
  const AstroCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo Astrofísico',
      theme: ThemeData.dark(useMaterial3: true),
      home: const CelestialCatalogScreen(),
    );
  }
}