


import 'package:flutter/material.dart'; // Importa los componentes visuales de Flutter.

// Clase que representa la pantalla principal de la aplicación.
class AplicacionScreen extends StatelessWidget { // Crea una pantalla que no necesita modificar su estado.
  const AplicacionScreen({super.key}); // Constructor de la pantalla principal.

  @override // Sobrescribe el método build de la clase padre.
  Widget build(BuildContext context) { // Construye la interfaz de la pantalla.
    return Scaffold( // Define la estructura principal de la aplicación.

      appBar: AppBar( // Crea la barra superior de navegación.
        title: const Text('Aplicación'), // Muestra el título Aplicación.
        backgroundColor: Colors.blue, // Establece el color azul de la barra.
        foregroundColor: Colors.white, // Establece el color blanco de los elementos.
      ), // Cierra la barra AppBar.

      drawer: Drawer( // Crea el menú lateral desplegable.
        child: ListView( // Organiza las opciones del menú en una lista vertical.
          padding: EdgeInsets.zero, // Elimina el espacio adicional superior de la lista.

          children: [ // Inicia la lista de opciones del menú.

            DrawerHeader( // Crea el encabezado del menú lateral.
              decoration: const BoxDecoration( // Configura la decoración del encabezado.
                color: Colors.blue, // Establece el fondo azul.
              ), // Cierra la decoración.

              child: Column( // Organiza verticalmente los elementos del encabezado.
                crossAxisAlignment: CrossAxisAlignment.start, // Alinea los elementos a la izquierda.
                children: [ // Inicia los elementos del encabezado.

                  const CircleAvatar( // Crea una imagen circular para el usuario.
                    radius: 28, // Define el tamaño del círculo.
                    backgroundColor: Colors.white, // Establece el fondo blanco.
                    child: Icon( // Coloca un icono dentro del círculo.
                      Icons.person, // Representa la imagen de una persona.
                      size: 35, // Define el tamaño del icono.
                      color: Colors.blue, // Establece el color azul del icono.
                    ), // Cierra el icono.
                  ), // Cierra el avatar circular.

                  const SizedBox(height: 10), // Agrega separación debajo del avatar.

                  const Text( // Muestra el nombre del usuario.
                    'Usuario', // Define el texto que aparece en el encabezado.
                    style: TextStyle( // Configura el estilo del texto.
                      color: Colors.white, // Establece el color blanco.
                      fontSize: 16, // Define el tamaño de la letra.
                      fontWeight: FontWeight.bold, // Coloca el texto en negrita.
                    ), // Cierra la configuración del texto.
                  ), // Cierra el nombre del usuario.

                ], // Finaliza los elementos del encabezado.
              ), // Cierra la columna del encabezado.
            ), // Cierra DrawerHeader.

            ListTile( // Crea la primera opción del menú.
              leading: const Icon(Icons.home_outlined), // Muestra el icono de Inicio.
              title: const Text('Inicio'), // Muestra el nombre Inicio.
              onTap: () { // Define la acción al seleccionar la opción.
                Navigator.pop(context); // Cierra el menú lateral.
              }, // Finaliza la acción de Inicio.
            ), // Cierra la primera opción.

            ListTile( // Crea la segunda opción del menú.
              leading: const Icon(Icons.person_outline), // Muestra el icono de Perfil.
              title: const Text('Perfil'), // Muestra el nombre Perfil.
              onTap: () { // Define la acción al seleccionar la opción.
                Navigator.pop(context); // Cierra el menú lateral.
              }, // Finaliza la acción de Perfil.
            ), // Cierra la segunda opción.

            ListTile( // Crea la tercera opción del menú.
              leading: const Icon(Icons.settings_outlined), // Muestra el icono de Configuración.
              title: const Text('Configuración'), // Muestra el nombre Configuración.
              onTap: () { // Define la acción al seleccionar la opción.
                Navigator.pop(context); // Cierra el menú lateral.
              }, // Finaliza la acción de Configuración.
            ), // Cierra la tercera opción.

            ListTile( // Crea la cuarta opción del menú.
              leading: const Icon(Icons.logout), // Muestra el icono de Cerrar sesión.
              title: const Text('Cerrar sesión'), // Muestra el nombre Cerrar sesión.
              onTap: () { // Define la acción al seleccionar la opción.
                Navigator.pop(context); // Cierra primero el menú lateral.
                Navigator.pop(context); // Regresa a la pantalla de Login.
              }, // Finaliza la acción de Cerrar sesión.
            ), // Cierra la cuarta opción.

          ], // Finaliza la lista de opciones.
        ), // Cierra ListView.
      ), // Cierra Drawer.

      body: const Center( // Centra el contenido en la pantalla principal.
        child: Column( // Organiza verticalmente el icono y el mensaje.
          mainAxisAlignment: MainAxisAlignment.center, // Centra los elementos verticalmente.
          children: [ // Inicia los elementos del contenido central.

            Icon( // Crea el icono representativo de la aplicación.
              Icons.app_registration, // Selecciona el icono de registro.
              size: 55, // Establece el tamaño del icono.
              color: Colors.blue, // Establece el color azul.
            ), // Cierra el icono.

            SizedBox(height: 12), // Agrega espacio entre el icono y el mensaje.

            Text( // Crea el mensaje de bienvenida.
              'Bienvenido a la aplicación', // Define el texto que verá el usuario.
              style: TextStyle( // Configura la apariencia del mensaje.
                fontSize: 16, // Establece el tamaño de la letra.
                color: Colors.black87, // Define un color negro suave.
              ), // Cierra el estilo del texto.
            ), // Cierra el mensaje de bienvenida.

          ], // Finaliza los elementos centrales.
        ), // Cierra Column.
      ), // Cierra Center.
    ); // Cierra Scaffold.
  } // Cierra el método build.
} // Cierra la clase AplicacionScreen.

