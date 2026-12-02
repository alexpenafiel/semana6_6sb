
import 'package:flutter/material.dart'; // Importa los widgets y componentes visuales de Flutter.
import 'package:semana6_6sb/aplicacion.dart'; // Importa la pantalla principal ubicada directamente dentro de lib.

// Clase que representa la pantalla de inicio de sesión.
class LoginScreen extends StatefulWidget { // Crea una pantalla que puede manejar estados.
  const LoginScreen({super.key}); // Constructor de la pantalla Login.

  @override // Sobrescribe el método createState.
  State<LoginScreen> createState() => _LoginScreenState(); // Crea el estado de la pantalla.
} // Cierra la clase LoginScreen.

// Clase que controla los datos y las acciones del formulario.
class _LoginScreenState extends State<LoginScreen> { // Define el estado de la pantalla Login.
  final usuarioController = TextEditingController(); // Permite capturar el texto del campo Usuario.
  final contrasenaController = TextEditingController(); // Permite capturar el texto de Contraseña.

  @override // Sobrescribe el método dispose para liberar recursos.
  void dispose() { // Se ejecuta cuando se cierra la pantalla.
    usuarioController.dispose(); // Libera los recursos del controlador de usuario.
    contrasenaController.dispose(); // Libera los recursos del controlador de contraseña.
    super.dispose(); // Ejecuta la limpieza correspondiente de la clase padre.
  } // Cierra el método dispose.

  @override // Indica que se sobrescribe el método build.
  Widget build(BuildContext context) { // Construye la interfaz del Login.
    return Scaffold( // Proporciona la estructura principal de la pantalla.
      appBar: AppBar( // Crea la barra superior de la aplicación.
        title: const Text('LOGIN'), // Muestra el título LOGIN.
      ), // Cierra la barra superior.

      body: Padding( // Agrega espacio alrededor del formulario.
        padding: const EdgeInsets.all(16.0), // Establece un margen interno de 16 píxeles.
        child: Column( // Organiza los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center, // Centra los elementos verticalmente.
          children: [ // Inicia la lista de componentes del formulario.

            TextField( // Crea el campo para escribir el usuario.
              controller: usuarioController, // Vincula el campo con su controlador.
              decoration: const InputDecoration( // Configura la apariencia del campo.
                labelText: 'Usuario', // Muestra la etiqueta Usuario.
                border: OutlineInputBorder(), // Coloca un borde alrededor del campo.
              ), // Cierra la decoración del primer campo.
            ), // Cierra el campo de usuario.

            const SizedBox(height: 16.0), // Agrega separación entre los campos.

            TextField( // Crea el campo para escribir la contraseña.
              controller: contrasenaController, // Vincula el campo con su controlador.
              obscureText: true, // Oculta los caracteres de la contraseña.
              decoration: const InputDecoration( // Configura la apariencia del campo.
                labelText: 'Contraseña', // Muestra la etiqueta Contraseña.
                border: OutlineInputBorder(), // Coloca un borde alrededor del campo.
              ), // Cierra la decoración del segundo campo.
            ), // Cierra el campo de contraseña.

            const SizedBox(height: 16.0), // Agrega espacio antes del botón.

            ElevatedButton( // Crea el botón para ingresar al sistema.
              onPressed: () { // Define la acción que se ejecuta al presionar el botón.

                // Comprueba si el usuario y la contraseña son correctos.
                if (usuarioController.text == 'usuario' && contrasenaController.text == '1234') { // Valida las dos credenciales.

                  Navigator.push( // Permite navegar hacia otra pantalla.
                    context, // Identifica el contexto actual de la aplicación.
                    MaterialPageRoute( // Define la ruta de navegación.
                      builder: (context) => const AplicacionScreen(), // Construye la pantalla principal.
                    ), // Cierra la ruta de navegación.
                  ); // Ejecuta la navegación a Aplicación.

                } else { // Se ejecuta cuando las credenciales son incorrectas.

                  ScaffoldMessenger.of(context).showSnackBar( // Permite mostrar un mensaje temporal.
                    const SnackBar( // Crea el mensaje de notificación.
                      content: Text('Usuario o contraseña incorrectos'), // Define el mensaje de error.
                    ), // Cierra el SnackBar.
                  ); // Muestra el mensaje en la pantalla.
                } // Cierra la condición de validación.
              }, // Cierra la acción del botón.

              child: const Text('INGRESAR'), // Define el texto que aparece en el botón.
            ), // Cierra el botón ElevatedButton.

          ], // Finaliza la lista de componentes.
        ), // Cierra la organización vertical Column.
      ), // Cierra el espacio Padding.
    ); // Cierra la estructura Scaffold.
  } // Cierra el método build.
} // Cierra la clase LoginScreen.

