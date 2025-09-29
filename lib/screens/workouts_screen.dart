import 'package:flutter/material.dart';
import 'workout_detail_screen.dart';

class WorkoutsScreen extends StatefulWidget {
  @override
  _WorkoutsScreenState createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  List<Map<String, dynamic>> workouts = [
    {
      'name': 'Press de Banca',
      'muscle': 'Pecho',
      'sets': '4x10',
      'description': 'Ejercicio fundamental para desarrollo del pectoral. Trabaja principalmente el pectoral mayor, deltoides anterior y tríceps.',
      'icon': Icons.fitness_center,
    },
    {
      'name': 'Sentadillas',
      'muscle': 'Piernas',
      'sets': '3x12',
      'description': 'Ejercicio completo para piernas y glúteos. Fortalece cuádriceps, isquiotibiales y glúteos.',
      'icon': Icons.directions_run,
    },
    {
      'name': 'Dominadas',
      'muscle': 'Espalda',
      'sets': '4x8',
      'description': 'Excelente para espalda y brazos. Desarrolla dorsal ancho, redondo mayor y bíceps.',
      'icon': Icons.self_improvement,
    },
    {
      'name': 'Press Militar',
      'muscle': 'Hombros',
      'sets': '4x10',
      'description': 'Desarrollo completo de hombros. Enfocado en deltoides anterior y medio.',
      'icon': Icons.arrow_upward,
    },
    {
      'name': 'Peso Muerto',
      'muscle': 'Espalda Baja',
      'sets': '3x8',
      'description': 'Ejercicio compuesto para espalda baja y cadena posterior.',
      'icon': Icons.fitness_center,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mis Rutinas'),
        backgroundColor: Color(0xFF1A1A1A),
        foregroundColor: Colors.amber,
      ),
      body: ListView.builder(
        itemCount: workouts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(8),
            color: Color(0xFF2D2D2D),
            child: ListTile(
              leading: Icon(workouts[index]['icon'], color: Colors.amber),
              title: Text(
                workouts[index]['name'],
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${workouts[index]['muscle']} - ${workouts[index]['sets']}',
                style: TextStyle(color: Colors.grey),
              ),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.amber),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WorkoutDetailScreen(workout: workouts[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewWorkout,
        child: Icon(Icons.add),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
    );
  }

  void _addNewWorkout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF2D2D2D),
        title: Text('Nueva Rutina', style: TextStyle(color: Colors.white)),
        content: Text('¿Quieres crear una rutina personalizada?', 
                     style: TextStyle(color: Colors.grey)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Función de nueva rutina - Próximamente'),
                  backgroundColor: Colors.amber,
                ),
              );
            },
            child: Text('Crear', style: TextStyle(color: Colors.black)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
            ),
          ),
        ],
      ),
    );
  }
}