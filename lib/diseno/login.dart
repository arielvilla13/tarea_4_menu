// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';
// Importa la pantalla principal de la aplicación para navegar hacia ella
import 'aplicacion.dart';

// Define la clase LoginScreen como un widget con estado (StatefulWidget) para validar el formulario
class LoginScreen extends StatefulWidget {
  // Constructor constante de la clase LoginScreen
  const LoginScreen({super.key});

  // Crea el estado mutable asociado al widget LoginScreen
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Clase privada que maneja el estado y los controladores del formulario de Login
class _LoginScreenState extends State<LoginScreen> {
  // Clave global para identificar y validar el formulario
  final _formKey = GlobalKey<FormState>();
  // Controlador de texto para capturar el nombre de usuario ingresado
  final TextEditingController usuarioController = TextEditingController();
  // Controlador de texto para capturar la contraseña ingresada
  final TextEditingController claveController = TextEditingController();

  // Libera la memoria de los controladores cuando el widget se destruye
  @override
  void dispose() {
    // Libera el controlador de usuario
    usuarioController.dispose();
    // Libera el controlador de clave
    claveController.dispose();
    // Llama al método dispose de la clase padre
    super.dispose();
  }

  // Construye la interfaz gráfica de la pantalla de inicio de sesión
  @override
  Widget build(BuildContext context) {
    // Retorna un Scaffold con barra superior y cuerpo centrado
    return Scaffold(
      // Configura la barra superior del Login
      appBar: AppBar(
        // Título del AppBar
        title: const Text('Inicio de Sesión'),
        // Color de fondo azul
        backgroundColor: Colors.blue,
        // Color blanco para el texto
        foregroundColor: Colors.white,
      ),
      // Agrega margen interno alrededor del formulario
      body: Padding(
        // Aplica relleno uniforme de 24 píxeles en todos los lados
        padding: const EdgeInsets.all(24.0),
        // Crea el widget Form vinculado a _formKey para validar los campos
        child: Form(
          // Asigna la clave global de validación al formulario
          key: _formKey,
          // Organiza los campos y el botón en una columna vertical
          child: Column(
            // Centra los elementos verticalmente
            mainAxisAlignment: MainAxisAlignment.center,
            // Lista de widgets hijos del formulario
            children: [
              // Ícono decorativo de candado en la parte superior
              const Icon(Icons.lock_outline, size: 80, color: Colors.blue),
              // Espacio vertical de 24 píxeles
              const SizedBox(height: 24),
              // Campo de texto validado para el nombre de usuario
              TextFormField(
                // Asocia el controlador de usuario
                controller: usuarioController,
                // Decoración visual del campo con etiqueta y borde
                decoration: const InputDecoration(
                  // Etiqueta flotante del campo usuario
                  labelText: 'Usuario',
                  // Ícono de persona al inicio del campo
                  prefixIcon: Icon(Icons.person),
                  // Borde rectangular alrededor del campo
                  border: OutlineInputBorder(),
                ),
                // Función que valida que el campo usuario no esté vacío
                validator: (value) {
                  // Verifica si el valor es nulo o solo contiene espacios
                  if (value == null || value.trim().isEmpty) {
                    // Retorna mensaje de error si está vacío
                    return 'Por favor, ingrese su usuario';
                  }
                  // Retorna null cuando el campo es válido
                  return null;
                },
              ),
              // Espacio vertical de 16 píxeles
              const SizedBox(height: 16),
              // Campo de texto validado para la contraseña
              TextFormField(
                // Asocia el controlador de clave
                controller: claveController,
                // Oculta los caracteres escritos por seguridad
                obscureText: true,
                // Decoración visual del campo de contraseña
                decoration: const InputDecoration(
                  // Etiqueta flotante del campo contraseña
                  labelText: 'Contraseña',
                  // Ícono de candado al inicio del campo
                  prefixIcon: Icon(Icons.lock),
                  // Borde rectangular alrededor del campo
                  border: OutlineInputBorder(),
                ),
                // Función que valida que la contraseña no esté vacía
                validator: (value) {
                  // Verifica si el valor es nulo o solo contiene espacios
                  if (value == null || value.trim().isEmpty) {
                    // Retorna mensaje de error si está vacío
                    return 'Por favor, ingrese su contraseña';
                  }
                  // Retorna null cuando el campo es válido
                  return null;
                },
              ),
              // Espacio vertical de 24 píxeles
              const SizedBox(height: 24),
              // Botón ancho para enviar el formulario e iniciar sesión
              SizedBox(
                // Ocupa todo el ancho horizontal disponible
                width: double.infinity,
                // Define la altura del botón en 48 píxeles
                height: 48,
                // Botón elevado principal de ingreso
                child: ElevatedButton(
                  // Estilo visual azul con texto blanco
                  style: ElevatedButton.styleFrom(
                    // Color de fondo azul del botón
                    backgroundColor: Colors.blue,
                    // Color blanco para el texto del botón
                    foregroundColor: Colors.white,
                  ),
                  // Acción al presionar el botón Ingresar
                  onPressed: () {
                    // Verifica si los campos del formulario cumplen las validaciones
                    if (_formKey.currentState!.validate()) {
                      // Reemplaza LoginScreen por AplicacionScreen enviando el usuario escrito
                      Navigator.pushReplacement(
                        // Contexto actual de navegación
                        context,
                        // Define la transición de ruta hacia AplicacionScreen
                        MaterialPageRoute(
                          // Construye AplicacionScreen pasando el texto del usuario
                          builder: (context) => AplicacionScreen(
                            // Envía el nombre de usuario sin espacios alrededor
                            usuario: usuarioController.text.trim(),
                          ),
                        ),
                      );
                    }
                  },
                  // Texto del botón
                  child: const Text('Ingresar', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}