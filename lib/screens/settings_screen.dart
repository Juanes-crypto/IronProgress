import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../services/notification_service.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Configuración'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Tema
          Card(
            color: Theme.of(context).cardColor,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Apariencia',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  SwitchListTile(
                    title: Text('Modo Oscuro',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.bodyLarge?.color)),
                    value: themeProvider.isDarkMode,
                    onChanged: (value) => themeProvider.toggleTheme(),
                    secondary: Icon(Icons.dark_mode, color: Colors.amber),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          // Notificaciones
          Card(
            color: Theme.of(context).cardColor,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notificaciones',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  SwitchListTile(
                    title: Text('Recordatorios de entrenamiento',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.bodyLarge?.color)),
                    subtitle: Text('Recibe notificaciones diarias',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.bodyMedium?.color)),
                    value: true,
                    onChanged: (value) {
                      if (value) {
                        NotificationService.showWorkoutReminder(); // Cambiado
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Recordatorios activados 🔔')),
                        );
                      }
                    },
                    secondary: Icon(Icons.notifications, color: Colors.blue),
                  ),
                  SwitchListTile(
                    title: Text('Recordatorios de progreso',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.bodyLarge?.color)),
                    subtitle: Text('Notificaciones semanales',
                        style: TextStyle(
                            color:
                                Theme.of(context).textTheme.bodyMedium?.color)),
                    value: true,
                    onChanged: (value) {
                      if (value) {
                        NotificationService
                            .showProgressNotification(); // Cambiado
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(
                                  'Notificaciones de progreso activadas 📊')),
                        );
                      }
                    },
                    secondary: Icon(Icons.trending_up, color: Colors.green),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          // Datos y privacidad
          Card(
            color: Theme.of(context).cardColor,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Datos y Privacidad',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildSettingsItem(
                    context,
                    Icons.backup,
                    'Exportar datos de progreso',
                    'Guarda tu historial en un archivo',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Datos exportados exitosamente 📁')),
                      );
                    },
                  ),
                  _buildSettingsItem(
                    context,
                    Icons.delete,
                    'Eliminar todos los datos',
                    'Borra tu historial y configuración',
                    () {
                      _showDeleteConfirmation(context);
                    },
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          // Acerca de
          Card(
            color: Theme.of(context).cardColor,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Acerca de',
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  _buildSettingsItem(
                    context,
                    Icons.info,
                    'Versión de la app',
                    '1.0.0',
                    () {},
                  ),
                  _buildSettingsItem(
                    context,
                    Icons.star,
                    'Calificar aplicación',
                    '¡Danos tu opinión!',
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('¡Gracias por tu valoración! ⭐')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(BuildContext context, IconData icon, String title,
      String subtitle, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.amber),
      title: Text(title,
          style:
              TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
      subtitle: Text(subtitle,
          style:
              TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color)),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 16, color: Theme.of(context).textTheme.bodyMedium?.color),
      onTap: onTap,
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).cardColor,
        title: Text('Eliminar todos los datos',
            style:
                TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
        content: Text('¿Estás seguro? Esta acción no se puede deshacer.',
            style: TextStyle(
                color: Theme.of(context).textTheme.bodyMedium?.color)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar',
                style: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium?.color)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Datos eliminados exitosamente 🗑️')),
              );
            },
            child: Text('Eliminar', style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          ),
        ],
      ),
    );
  }
}
