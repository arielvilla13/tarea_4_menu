// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';

// Define la clase ConfiguracionScreen como StatefulWidget para controlar el estado de los Switch
class ConfiguracionScreen extends StatefulWidget {
  // Constructor constante de la clase ConfiguracionScreen
  const ConfiguracionScreen({super.key});

  // Crea el estado mutable asociado a ConfiguracionScreen
  @override
  State<ConfiguracionScreen> createState() => _ConfiguracionScreenState();
}

// Clase privada que administra el estado de los interruptores (Switch)
class _ConfiguracionScreenState extends State<ConfiguracionScreen> {
  // Variable booleana que guarda el estado del interruptor de Notificaciones
  bool _notificaciones = true;
  // Variable booleana que guarda el estado del interruptor de Modo oscuro
  bool _modoOscuro = false;
  // Variable booleana que guarda el estado del interruptor de Sonido
  bool _sonido = true;

  // Sobrescribe el método build para dibujar la interfaz gráfica de la pantalla
  @override
  Widget build(BuildContext context) {
    // Retorna un Scaffold con la estructura base de la vista
    return Scaffold(
      // Configura la barra superior (AppBar)
      appBar: AppBar(
        // Asigna el título "Configuracion" al AppBar
        title: const Text('Configuracion'),
        // Asigna el color de fondo azul al AppBar
        backgroundColor: Colors.blue,
        // Asigna el color blanco al título y a la flecha de regresar
        foregroundColor: Colors.white,
      ),
      // Crea una columna para organizar el encabezado y los interruptores verticalmente
      body: Column(
        // Lista de widgets hijos de la columna
        children: [
          // Agrega una separación superior de 30 píxeles
          const SizedBox(height: 30),
          // Muestra el ícono de configuración en tamaño 70 y color azul
          const Icon(Icons.wb_sunny_outlined, size: 70, color: Colors.blue),
          // Agrega una separación vertical de 10 píxeles
          const SizedBox(height: 10),
          // Muestra el encabezado "Configuracion" en negrita
          const Text(
            'Configuracion',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          // Agrega una separación vertical de 20 píxeles
          const SizedBox(height: 20),
          // Primer control interactivo SwitchListTile para Notificaciones
          SwitchListTile(
            // Etiqueta principal de la opción Notificaciones
            title: const Text('Notificaciones'),
            // Asigna el valor booleano actual de notificaciones
            value: _notificaciones,
            // Función que se ejecuta al cambiar el estado del interruptor
            onChanged: (bool valor) {
              // Actualiza el estado interno y redibuja la pantalla
              setState(() {
                // Guarda el nuevo estado seleccionado por el usuario
                _notificaciones = valor;
              });
            },
          ),
          // Línea divisoria horizontal delgada entre opciones
          const Divider(height: 1),
          // Segundo control interactivo SwitchListTile para Modo oscuro
          SwitchListTile(
            // Etiqueta principal de la opción Modo oscuro
            title: const Text('Modo oscuro'),
            // Asigna el valor booleano actual de modo oscuro
            value: _modoOscuro,
            // Función que se ejecuta al cambiar el estado del interruptor
            onChanged: (bool valor) {
              // Actualiza el estado interno y redibuja la pantalla
              setState(() {
                // Guarda el nuevo estado seleccionado por el usuario
                _modoOscuro = valor;
              });
            },
          ),
          // Línea divisoria horizontal delgada entre opciones
          const Divider(height: 1),
          // Tercer control interactivo SwitchListTile para Sonido
          SwitchListTile(
            // Etiqueta principal de la opción Sonido
            title: const Text('Sonido'),
            // Asigna el valor booleano actual de sonido
            value: _sonido,
            // Función que se ejecuta al cambiar el estado del interruptor
            onChanged: (bool valor) {
              // Actualiza el estado interno y redibuja la pantalla
              setState(() {
                // Guarda el nuevo estado seleccionado por el usuario
                _sonido = valor;
              });
            },
          ),
        ],
      ),
    );
  }
}