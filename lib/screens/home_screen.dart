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
            onPressed: () {},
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
            _buildNavigationCard(
              '💪 Mis Rutinas',
              'Gestiona tus entrenamientos',
              Icons.fitness_center,
              Colors.amber,
              () => Navigator.pushNamed(context, '/workouts'),
            ),
            _buildNavigationCard(
              '📊 Mi Progreso',
              'Revisa tu evolución',
              Icons.analytics,
              Colors.green,
              () => Navigator.pushNamed(context, '/progress'),
            ),
            _buildNavigationCard(
              '👤 Mi Perfil',
              'Actualiza tus datos',
              Icons.person,
              Colors.blue,
              () => Navigator.pushNamed(context, '/profile'),
            ),
            SizedBox(height: 30),
            Text(
              'Acciones Rápidas',
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyLarge?.color,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildQuickAction(
                    '📊 Registrar Progreso',
                    Icons.add_chart,
                    Colors.green,
                    () {
                      // Navegar a registro de progreso
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('¡Vamos a registrar tu progreso! 📈')),
                      );
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _buildQuickAction(
                    '⚙️ Ajustes',
                    Icons.settings,
                    Colors.blue,
                    () {
                      Navigator.pushNamed(context, '/settings');
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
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
          Divider(color: Colors.grey),
          _buildDrawerItem(
            Icons.settings,
            'Configuración',
            () {},
          ),
          _buildDrawerItem(
            Icons.help,
            'Ayuda',
            () {},
          ),
          _buildDrawerItem(
            Icons.exit_to_app,
            'Cerrar Sesión',
            () {
              Navigator.pop(context);
              // Aquí iría la lógica de logout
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

  Widget _buildNavigationCard(String title, String subtitle, IconData icon,
      Color color, VoidCallback onTap) {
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

  Widget _buildQuickAction(String title, IconData icon, Color color, VoidCallback onTap) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF2D2D2D),
        foregroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      icon: Icon(icon, color: color),
      label: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
      onPressed: onTap,
    );
  }
}
