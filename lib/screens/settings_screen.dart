import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'ai_workout_generator.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Configuración',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.amber),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tema claro/oscuro
            Card(
              elevation: 2,
              color: Colors.grey[900],
              child: ListTile(
                leading: Icon(
                  themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: Colors.amber,
                ),
                title: const Text(
                  'Modo Oscuro',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: const Text(
                  'Activar/desactivar modo oscuro',
                  style: TextStyle(color: Colors.grey),
                ),
                trailing: Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (bool value) {
                    // SOLUCIÓN: Si toggleTheme no recibe parámetros
                    if (value != themeProvider.isDarkMode) {
                      themeProvider.toggleTheme();
                    }
                  },
                  activeColor: Colors.amber,
                  activeTrackColor: Colors.amber.withOpacity(0.5),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Información de la app
            Card(
              elevation: 2,
              color: Colors.grey[900],
              child: const ListTile(
                leading: Icon(
                  Icons.info_outline,
                  color: Colors.amber,
                ),
                title: Text(
                  'Información de la App',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: Text(
                  'IronProgress v1.0.0',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Enlace al generador de IA
            Card(
              elevation: 2,
              color: Colors.grey[900],
              child: ListTile(
                leading: const Icon(
                  Icons.auto_awesome,
                  color: Colors.amber,
                ),
                title: const Text(
                  'Generador de Entrenamientos IA',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: const Text(
                  'Crea rutinas personalizadas con IA',
                  style: TextStyle(color: Colors.grey),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.amber,
                  size: 16,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AIWorkoutGenerator(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}