
import 'package:flutter/material.dart'; // Importa las herramientas visuales de Flutter.
import 'package:semana6_6sb/diseno/login.dart'; // Importa la pantalla Login desde la carpeta diseno.

// Función principal que inicia la ejecución del programa.
void main() { // Define el punto de entrada de la aplicación.
  runApp(const MyApp()); // Ejecuta el widget principal de la aplicación.
} // Cierra la función main.

// Clase principal que configura la aplicación.
class MyApp extends StatelessWidget { // Crea un widget que no necesita modificar su estado.
  const MyApp({super.key}); // Constructor de la clase MyApp.

  @override // Indica que se está sobrescribiendo un método de la clase padre.
  Widget build(BuildContext context) { // Construye la interfaz principal.
    return MaterialApp( // Configura la aplicación utilizando Material Design.
      debugShowCheckedModeBanner: false, // Oculta la etiqueta de depuración.
      home: const LoginScreen(), // Establece Login como primera pantalla.
    ); // Cierra la configuración de MaterialApp.
  } // Cierra el método build.
} // Cierra la clase MyApp.


