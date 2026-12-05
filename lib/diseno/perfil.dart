/// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';

// Define la clase PerfilScreen como un widget sin estado (StatelessWidget)
class PerfilScreen extends StatelessWidget {
  // Declara la variable final String usuario que recibirá el dato desde el Login
  final String usuario;

  // Constructor de la clase que requiere obligatoriamente el parámetro usuario
  const PerfilScreen({super.key, required this.usuario});

  // Sobrescribe el método build para dibujar la interfaz gráfica de la pantalla
  @override
  Widget build(BuildContext context) {
    // Retorna un Scaffold con la estructura base de la vista
    return Scaffold(
      // Configura la barra superior (AppBar)
      appBar: AppBar(
        // Asigna el título "Perfil" al AppBar
        title: const Text('Perfil'),
        // Asigna el color de fondo azul al AppBar
        backgroundColor: Colors.blue,
        // Asigna el color blanco al título y a la flecha de regresar
        foregroundColor: Colors.white,
      ),
      // Centra todo el contenido del cuerpo de la pantalla
      body: Center(
        // Crea una columna para apilar el ícono y los textos verticalmente
        child: Column(
          // Centra los hijos de la columna en el eje vertical
          mainAxisAlignment: MainAxisAlignment.center,
          // Lista de widgets hijos de la columna
          children: [
            // Muestra el ícono de cuenta de usuario en tamaño 100 y color azul
            const Icon(Icons.account_circle, size: 100, color: Colors.blue),
            // Agrega una separación vertical de 20 píxeles
            const SizedBox(height: 20),
            // Muestra el encabezado "Datos del usuario" en negrita
            const Text(
              'Datos del usuario',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // Agrega una separación vertical de 10 píxeles
            const SizedBox(height: 10),
            // Muestra dinámicamente el nombre del usuario recibido desde el Login
            Text(
              'Usuario: $usuario',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}