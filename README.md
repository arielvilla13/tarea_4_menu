# Tarea 4 - Menú Drawer (Grupo 7)

Aplicación móvil hecha en Flutter para la **Tarea 4** de la Universidad Agraria del Ecuador. El proyecto implementa un inicio de sesión con validación y un menú lateral (`Drawer`) para moverse entre las distintas pantallas de la app.

## Integrantes - Grupo 7

- Villavicencio Osorio Ariel Santiago
- Martillo Palma Jesús Alberto
- Nazareno Reyes Santiago Alexander
- Poveda Vera Gregory Steve
- Velarde Jacome Heidy Jamilet
  
  

## Estructura y pantallas del proyecto

- **Login (`login.dart`):** Formulario de ingreso donde se validan los campos y se envía el nombre de usuario hacia la pantalla principal usando `Navigator.pushReplacement`.
- **Pantalla Principal (`aplicacion.dart`):** Muestra el saludo de bienvenida y contiene el `Drawer` con los datos del usuario y las opciones de navegación.
- **Inicio (`inicio.dart`):** Pantalla principal de bienvenida dentro del menú.
- **Perfil (`perfil.dart`):** Muestra en pantalla el nombre del usuario que inició sesión.
- **Configuración (`configuracion.dart`):** Opciones con interruptores (`SwitchListTile`) para activar o desactivar notificaciones, modo oscuro y sonido.
- **Cerrar sesión:** Abre un `AlertDialog` para confirmar la salida; al aceptar, regresa al `Login` bloqueando el botón de retroceso. salida; al aceptar, regresa al `Login` bloqueando el botón de retroceso.