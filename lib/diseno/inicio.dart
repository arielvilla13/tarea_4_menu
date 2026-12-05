// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';

// Define la clase InicioScreen como un widget sin estado (StatelessWidget)
class InicioScreen extends StatelessWidget {
  // Constructor constante de la clase InicioScreen
  const InicioScreen({super.key});

  // Sobrescribe el método build para construir la interfaz de la pantalla
  @override
  Widget build(BuildContext context) {
    // Retorna un Scaffold que proporciona la estructura básica de la pantalla
    return Scaffold(
      // Define la barra superior (AppBar) de la pantalla
      appBar: AppBar(
        // Establece el título "Inicio" en la barra superior
        title: const Text('Inicio'),
        // Establece el color de fondo azul
        backgroundColor: Colors.blue,
        // Establece el color blanco para el título y la flecha de retroceso
        foregroundColor: Colors.white,
      ),
      // Define el cuerpo (body) centrado en toda la pantalla
      body: const Center(
        // Organiza los elementos internos en una columna vertical
        child: Column(
          // Centra los elementos verticalmente
          mainAxisAlignment: MainAxisAlignment.center,
          // Lista de widgets hijos dentro de la columna
          children: [
            // Muestra el ícono de una casa (home) de tamaño 100 y color azul
            Icon(Icons.home, size: 100, color: Colors.blue),
            // Agrega un espacio vertical de 20 píxeles
            SizedBox(height: 20),
            // Muestra el texto "Pantalla de Inicio" centrado y en negrita
            Text(
              'Pantalla de Inicio',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}