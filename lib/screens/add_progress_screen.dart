import 'package:flutter/material.dart';

class AddProgressScreen extends StatefulWidget {
  @override
  _AddProgressScreenState createState() => _AddProgressScreenState();
}

class _AddProgressScreenState extends State<AddProgressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _weightController = TextEditingController();
  final _bodyFatController = TextEditingController();
  final _benchPressController = TextEditingController();
  final _pushUpsController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Registrar Progreso'),
        backgroundColor: Color(0xFF1A1A1A),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveProgress,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(
                'Registra tu progreso actual',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              
              _buildNumberField('Peso (kg)', _weightController, Icons.monitor_weight),
              _buildNumberField('Grasa corporal (%)', _bodyFatController, Icons.pie_chart),
              _buildNumberField('Press banca máximo (kg)', _benchPressController, Icons.fitness_center),
              _buildNumberField('Flexiones máximas', _pushUpsController, Icons.directions_run),
              
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Notas y observaciones',
                  labelStyle: TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
                ),
                style: TextStyle(color: Colors.white),
              ),
              
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: _saveProgress,
                child: Text('GUARDAR PROGRESO'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberField(String label, TextEditingController controller, IconData icon) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: TextFormField(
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
      ),
    );
  }

  void _saveProgress() {
    if (_formKey.currentState!.validate()) {
      // Aquí guardaríamos en la base de datos
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('¡Progreso registrado exitosamente! 📊'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }
}