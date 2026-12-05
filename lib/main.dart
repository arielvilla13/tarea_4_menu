// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';
// Importa la pantalla de Login ubicada dentro de la carpeta diseno
import 'diseno/login.dart';

// Función principal que inicia la ejecución de la aplicación Flutter
void main() {
  // Ejecuta el widget raíz MyApp
  runApp(const MyApp());
}

// Clase principal de la aplicación que configura el tema y la ruta inicial
class MyApp extends StatelessWidget {
  // Constructor constante de MyApp
  const MyApp({super.key});

  // Construye la configuración global de MaterialApp
  @override
  Widget build(BuildContext context) {
    // Retorna el contenedor principal de la app
    return MaterialApp(
      // Oculta la etiqueta roja de "DEBUG" en la esquina superior derecha
      debugShowCheckedModeBanner: false,
      // Título general de la aplicación
      title: 'Taller 8 - Menú Drawer',
      // Define el tema visual con color azul principal
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Establece LoginScreen como la primera pantalla al abrir la app
      home: const LoginScreen(),
    );
  }
}