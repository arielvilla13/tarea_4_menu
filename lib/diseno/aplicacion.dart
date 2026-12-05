// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';
// Importa la pantalla de Inicio para navegar desde el menú lateral
import 'inicio.dart';
// Importa la pantalla de Perfil para pasarle el usuario autenticado
import 'perfil.dart';
// Importa la pantalla de Configuración con controles Switch
import 'configuracion.dart';
// Importa la pantalla de Login para regresar al cerrar sesión
import 'login.dart';

// Define la clase AplicacionScreen como un widget sin estado (StatelessWidget)
class AplicacionScreen extends StatelessWidget {
  // Declara la variable final String usuario que recibe el dato desde el Login
  final String usuario;

  // Constructor de la clase que requiere obligatoriamente el parámetro usuario
  const AplicacionScreen({super.key, required this.usuario});

  // Método privado que despliega el cuadro de diálogo de confirmación de salida
  void _confirmarCerrarSesion(BuildContext context) {
    // Muestra un cuadro de diálogo modal sobre la pantalla actual
    showDialog(
      // Pasa el contexto actual de construcción
      context: context,
      // Construye el contenido del cuadro de diálogo AlertDialog
      builder: (BuildContext dialogContext) {
        // Retorna el widget AlertDialog de Material Design
        return AlertDialog(
          // Define el título del cuadro de diálogo
          title: const Text('Cerrar sesion'),
          // Define el mensaje de confirmación dentro del diálogo
          content: const Text('Deseas cerrar la sesion?'),
          // Lista de botones de acción en la parte inferior del diálogo
          actions: [
            // Botón de texto para cancelar el cierre de sesión
            TextButton(
              // Acción al presionar CANCELAR: cierra únicamente el diálogo
              onPressed: () {
                // Cierra el AlertDialog regresando a la pantalla Aplicacion
                Navigator.pop(dialogContext);
              },
              // Texto en mayúsculas del botón cancelar
              child: const Text('CANCELAR'),
            ),
            // Botón de texto para confirmar y salir de la sesión
            TextButton(
              // Acción al presionar SALIR: cierra el diálogo y reemplaza la ruta por Login
              onPressed: () {
                // Cierra primero el cuadro de diálogo AlertDialog
                Navigator.pop(dialogContext);
                // Reemplaza la pantalla actual por LoginScreen evitando volver atrás
                Navigator.pushReplacement(
                  // Usa el contexto principal de AplicacionScreen
                  context,
                  // Define la transición de ruta hacia LoginScreen
                  MaterialPageRoute(
                    // Construye la instancia de la pantalla LoginScreen
                    builder: (context) => const LoginScreen(),
                  ),
                );
              },
              // Texto en mayúsculas del botón salir
              child: const Text('SALIR'),
            ),
          ],
        );
      },
    );
  }

  // Sobrescribe el método build para dibujar la interfaz gráfica principal
  @override
  Widget build(BuildContext context) {
    // Retorna un Scaffold con la estructura base de la aplicación
    return Scaffold(
      // Configura la barra superior (AppBar)
      appBar: AppBar(
        // Asigna el título "Aplicacion" al AppBar
        title: const Text('Aplicacion'),
        // Asigna el color de fondo azul al AppBar
        backgroundColor: Colors.blue,
        // Asigna el color blanco al título y al ícono del menú hamburguesa
        foregroundColor: Colors.white,
      ),
      // Configura el menú lateral desplegable (Drawer)
      drawer: Drawer(
        // Crea una lista desplazable para los elementos del menú
        child: ListView(
          // Elimina el relleno superior predeterminado del ListView
          padding: EdgeInsets.zero,
          // Lista de widgets que conforman el encabezado y las 4 opciones
          children: [
            // Encabezado azul del Drawer con la información del usuario
            UserAccountsDrawerHeader(
              // Establece el color de fondo azul del encabezado
              decoration: const BoxDecoration(color: Colors.blue),
              // Muestra el nombre del usuario que inició sesión
              accountName: Text(usuario),
              // Muestra un correo de referencia del usuario
              accountEmail: Text('$usuario@uagraria.edu.ec'),
              // Avatar circular con el ícono de persona
              currentAccountPicture: const CircleAvatar(
                // Color de fondo blanco para el círculo del avatar
                backgroundColor: Colors.white,
                // Ícono de usuario centrado dentro del avatar
                child: Icon(Icons.person, size: 40, color: Colors.blue),
              ),
            ),
            // Primera opción del menú: Inicio
            ListTile(
              // Ícono de casa a la izquierda de la opción
              leading: const Icon(Icons.home),
              // Texto de la opción Inicio
              title: const Text('Inicio'),
              // Acción al tocar Inicio: cierra Drawer y navega a InicioScreen
              onTap: () {
                // Cierra el menú lateral Drawer
                Navigator.pop(context);
                // Navega hacia la pantalla InicioScreen
                Navigator.push(
                  // Contexto de navegación actual
                  context,
                  // Ruta de transición hacia InicioScreen
                  MaterialPageRoute(
                    // Construye el widget InicioScreen
                    builder: (context) => const InicioScreen(),
                  ),
                );
              },
            ),
            // Segunda opción del menú: Perfil
            ListTile(
              // Ícono de persona a la izquierda de la opción
              leading: const Icon(Icons.person),
              // Texto de la opción Perfil
              title: const Text('Perfil'),
              // Acción al tocar Perfil: cierra Drawer y envía el usuario a PerfilScreen
              onTap: () {
                // Cierra el menú lateral Drawer
                Navigator.pop(context);
                // Navega hacia PerfilScreen pasando el nombre de usuario
                Navigator.push(
                  // Contexto de navegación actual
                  context,
                  // Ruta de transición hacia PerfilScreen
                  MaterialPageRoute(
                    // Construye PerfilScreen recibiendo la variable usuario
                    builder: (context) => PerfilScreen(usuario: usuario),
                  ),
                );
              },
            ),
            // Tercera opción del menú: Configuración
            ListTile(
              // Ícono de configuración a la izquierda de la opción
              leading: const Icon(Icons.settings),
              // Texto de la opción Configuracion
              title: const Text('Configuracion'),
              // Acción al tocar Configuracion: cierra Drawer y abre ConfiguracionScreen
              onTap: () {
                // Cierra el menú lateral Drawer
                Navigator.pop(context);
                // Navega hacia la pantalla ConfiguracionScreen
                Navigator.push(
                  // Contexto de navegación actual
                  context,
                  // Ruta de transición hacia ConfiguracionScreen
                  MaterialPageRoute(
                    // Construye el widget ConfiguracionScreen
                    builder: (context) => const ConfiguracionScreen(),
                  ),
                );
              },
            ),
            // Cuarta opción del menú: Cerrar sesión
            ListTile(
              // Ícono de salida a la izquierda de la opción
              leading: const Icon(Icons.exit_to_app),
              // Texto de la opción Cerrar sesion
              title: const Text('Cerrar sesion'),
              // Acción al tocar Cerrar sesion: cierra Drawer y abre AlertDialog
              onTap: () {
                // Cierra el menú lateral Drawer
                Navigator.pop(context);
                // Llama al método que despliega el AlertDialog de confirmación
                _confirmarCerrarSesion(context);
              },
            ),
          ],
        ),
      ),
      // Cuerpo central de la pantalla principal con saludo personalizado
      body: Center(
        // Texto centrado que da la bienvenida al usuario autenticado
        child: Text(
          // Cadena interpolada con el nombre de usuario
          'Bienvenido, $usuario',
          // Estilo de fuente en negrita y tamaño 22
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}