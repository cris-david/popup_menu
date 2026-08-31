import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(
        0xFF5B6987,
      ), // Color azul grisáceo de tu imagen
      elevation: 0,
      iconTheme: const IconThemeData(
        color: Colors.white,
      ), // Color del menú hamburguesa
      actions: [
        // Aquí agregamos el PopupMenuButton
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          tooltip: 'Mostrar menú',
          onSelected: (String choice) {
            // Aquí programas qué pasa cuando eligen una opción
            debugPrint('Opción seleccionada: $choice');
            // Puedes usar un switch(choice) para navegar o ejecutar funciones
          },
          itemBuilder: (BuildContext context) {
            return [
              const PopupMenuItem<String>(
                value: 'Editar',
                child: Row(
                  children: [
                    Icon(Icons.edit, color: Colors.black54),
                    SizedBox(width: 10),
                    Text('Editar'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'Eliminar',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.redAccent),
                    SizedBox(width: 10),
                    Text('Eliminar'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'Compartir',
                child: Row(
                  children: [
                    Icon(Icons.share, color: Colors.black54),
                    SizedBox(width: 10),
                    Text('Compartir'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'Configuración',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.black54),
                    SizedBox(width: 10),
                    Text('Configuración'),
                  ],
                ),
              ),
            ];
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
