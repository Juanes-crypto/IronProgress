import 'package:flutter/material.dart';
import '../services/local_storage.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _weightController = TextEditingController();
    _heightController = TextEditingController();
    _loadUserData();
  }

  _loadUserData() async {
    final userData = await LocalStorage.loadUserData();
    setState(() {
      _nameController.text = userData['name'];
      _emailController.text = userData['email'];
      _weightController.text = userData['weight'].toString();
      _heightController.text = userData['height'].toString();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Color(0xFF1A1A1A),
        body: Center(
          child: CircularProgressIndicator(color: Colors.amber),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Perfil'),
        backgroundColor: Color(0xFF1A1A1A),
        foregroundColor: Colors.amber,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Avatar y información
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.amber,
                      child: Icon(Icons.person, size: 50, color: Colors.black),
                    ),
                    SizedBox(height: 10),
                    Text(
                      _nameController.text,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      _emailController.text,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),

              // Información personal
              Text(
                'Información Personal',
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              
              _buildTextField('Nombre completo', _nameController, Icons.person),
              SizedBox(height: 15),
              _buildTextField('Email', _emailController, Icons.email),
              SizedBox(height: 15),
              _buildNumberField('Peso actual (kg)', _weightController, Icons.monitor_weight),
              SizedBox(height: 15),
              _buildNumberField('Altura (cm)', _heightController, Icons.height),
              
              SizedBox(height: 30),

              // Configuración
              Text(
                'Configuración',
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              
              SwitchListTile(
                title: Text('Modo Oscuro', style: TextStyle(color: Colors.white)),
                subtitle: Text('Activar tema oscuro', style: TextStyle(color: Colors.grey)),
                value: true,
                secondary: Icon(Icons.dark_mode, color: Colors.amber),
                onChanged: (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Modo claro/oscuro - Próximamente'),
                      backgroundColor: Colors.amber,
                    ),
                  );
                },
              ),
              
              SwitchListTile(
                title: Text('Notificaciones', style: TextStyle(color: Colors.white)),
                subtitle: Text('Recordatorios de entrenamiento', style: TextStyle(color: Colors.grey)),
                value: true,
                secondary: Icon(Icons.notifications, color: Colors.amber),
                onChanged: (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Configuración de notificaciones - Próximamente'),
                      backgroundColor: Colors.amber,
                    ),
                  );
                },
              ),

              SizedBox(height: 30),

              // Botón de guardar
              ElevatedButton(
                onPressed: _saveProfile,
                child: Text(
                  'GUARDAR CAMBIOS',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
              
              SizedBox(height: 20),
              
              // Estadísticas rápidas
              Card(
                color: Color(0xFF2D2D2D),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Estadísticas',
                        style: TextStyle(
                          color: Colors.amber,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem('15', 'Días activo'),
                          _buildStatItem('8', 'Rutinas completadas'),
                          _buildStatItem('3.2', 'kg perdidos'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey),
        prefixIcon: Icon(icon, color: Colors.amber),
        border: OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
      ),
      style: TextStyle(color: Colors.white),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor ingresa $label';
        }
        return null;
      },
    );
  }

  Widget _buildNumberField(String label, TextEditingController controller, IconData icon) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey),
        prefixIcon: Icon(icon, color: Colors.amber),
        border: OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
      ),
      style: TextStyle(color: Colors.white),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Por favor ingresa $label';
        }
        if (double.tryParse(value) == null) {
          return 'Ingresa un número válido';
        }
        return null;
      },
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: Colors.amber,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      LocalStorage.saveUserData({
        'name': _nameController.text,
        'email': _emailController.text,
        'weight': double.tryParse(_weightController.text) ?? 70.0,
        'height': int.tryParse(_heightController.text) ?? 170,
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('¡Perfil actualizado correctamente! ✅'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
}