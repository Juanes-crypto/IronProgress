import 'package:flutter/material.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final Map<String, dynamic> workout;

  WorkoutDetailScreen({required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(workout['name']),
        backgroundColor: Color(0xFF1A1A1A),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con imagen
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Color(0xFF2D2D2D),
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.4),
                    BlendMode.darken,
                  ),
                  image: NetworkImage('https://picsum.photos/400/200'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(
                child: Text(
                  workout['name'],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            
            // Información rápida
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildInfoItem(Icons.timer, '45 min', 'Duración'),
                _buildInfoItem(Icons.fitness_center, workout['sets'], 'Series'),
                _buildInfoItem(Icons.bolt, 'Intermedio', 'Dificultad'),
              ],
            ),
            SizedBox(height: 20),
            
            // Descripción
            Text(
              'Descripción',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              workout['description'],
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            SizedBox(height: 20),
            
            // Ejercicios
            Text(
              'Ejercicios incluidos',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            _buildExerciseItem('Press de Banca', '4x10', 'Pecho, Tríceps'),
            _buildExerciseItem('Sentadillas', '3x12', 'Piernas, Glúteos'),
            _buildExerciseItem('Curl de Bíceps', '3x15', 'Bíceps'),
            
            // Botón de comenzar
            SizedBox(height: 30),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _startWorkout(context);
                },
                child: Text(
                  'COMENZAR ENTRENAMIENTO',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.amber, size: 30),
        SizedBox(height: 5),
        Text(value, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildExerciseItem(String name, String sets, String muscles) {
    return Card(
      color: Color(0xFF2D2D2D),
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(Icons.fitness_center, color: Colors.amber),
        title: Text(name, style: TextStyle(color: Colors.white)),
        subtitle: Text(muscles, style: TextStyle(color: Colors.grey)),
        trailing: Text(sets, style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
      ),
    );
  }

  void _startWorkout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF2D2D2D),
        title: Text('¡Empezar Entrenamiento!', style: TextStyle(color: Colors.white)),
        content: Text(
          '¿Estás listo para comenzar esta rutina? Asegúrate de tener todo el equipo necesario.',
          style: TextStyle(color: Colors.grey),
        ),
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
                  content: Text('¡Entrenamiento iniciado! 💪'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: Text('Comenzar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}