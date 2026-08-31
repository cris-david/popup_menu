import 'package:flutter/material.dart';

// Importamos los componentes modulares
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/custom_bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(
        0xFF8C8E91,
      ), // Color de fondo principal según tu diseño
      // 1. Barra superior con el PopupMenuButton (los 3 puntos)
      appBar: CustomAppBar(),

      // 2. Menú lateral deslizante
      drawer: CustomDrawer(),

      // 3. Cuerpo central de la pantalla
      body: Center(
        child: Text(
          'Descubre nuevos destinos',
          style: TextStyle(
            fontSize: 18,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // 4. Barra de navegación inferior
      bottomNavigationBar: CustomBottomNav(),
    );
  }
}
