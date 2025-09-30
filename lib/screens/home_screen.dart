import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      appBar: AppBar(
        title: Text('IRONPROGRESS'),
        backgroundColor: Color(0xFF1A1A1A),
        foregroundColor: Colors.amber,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // Notificación temporal
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Notificaciones - Próximamente'),
                  backgroundColor: Colors.amber,
                ),
              );
            },
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¡Bienvenido de vuelta!',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              '¿Qué quieres hacer hoy?',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 30),
            
            // BOTONES DE NAVEGACIÓN - VERSIÓN CORREGIDA
            _buildNavigationCard(
              title: '💪 Mis Rutinas',
              subtitle: 'Gestiona tus entrenamientos',
              icon: Icons.fitness_center,
              color: Colors.amber,
              onTap: () => Navigator.pushNamed(context, '/workouts'),
            ),
            
            _buildNavigationCard(
              title: '📊 Mi Progreso',
              subtitle: 'Revisa tu evolución',
              icon: Icons.analytics,
              color: Colors.green,
              onTap: () => Navigator.pushNamed(context, '/progress'),
            ),
            
            _buildNavigationCard(
              title: '👤 Mi Perfil',
              subtitle: 'Actualiza tus datos',
              icon: Icons.person,
              color: Colors.blue,
              onTap: () => Navigator.pushNamed(context, '/profile'),
            ),

            // NUEVO BOTÓN IA - VERSIÓN CORREGIDA
            _buildNavigationCard(
              title: '🤖 Generador IA',
              subtitle: 'Crea rutinas personalizadas con IA',
              icon: Icons.auto_awesome,
              color: Colors.purple,
              onTap: () => Navigator.pushNamed(context, '/ai_generator'),
            ),
          ],
        ),
      ),
    );
  }

  // MÉTODO CORREGIDO CON PARÁMETROS NOMBRADOS
  Widget _buildNavigationCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Color(0xFF2D2D2D),
      margin: EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: color),
        onTap: onTap,
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Color(0xFF2D2D2D),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Color(0xFF1A1A1A),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.amber,
                  child: Icon(Icons.person, size: 30, color: Colors.black),
                ),
                SizedBox(height: 10),
                Text(
                  'Usuario',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'usuario@email.com',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          _buildDrawerItem(
            Icons.home,
            'Inicio',
            () => Navigator.pop(context),
          ),
          _buildDrawerItem(
            Icons.fitness_center,
            'Rutinas',
            () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/workouts');
            },
          ),
          _buildDrawerItem(
            Icons.analytics,
            'Progreso',
            () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/progress');
            },
          ),
          _buildDrawerItem(
            Icons.person,
            'Perfil',
            () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/profile');
            },
          ),
          _buildDrawerItem(
            Icons.auto_awesome,
            'Generador IA',
            () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/ai_generator');
            },
          ),
          Divider(color: Colors.grey),
          _buildDrawerItem(
            Icons.settings,
            'Configuración',
            () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/settings');
            },
          ),
          _buildDrawerItem(
            Icons.help,
            'Ayuda',
            () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Centro de ayuda - Próximamente')),
              );
            },
          ),
          _buildDrawerItem(
            Icons.exit_to_app,
            'Cerrar Sesión',
            () {
              Navigator.pop(context);
              // Aquí iría la lógica de logout
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Sesión cerrada')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.amber),
      title: Text(title, style: TextStyle(color: Colors.white)),
      onTap: onTap,
    );
  }
}