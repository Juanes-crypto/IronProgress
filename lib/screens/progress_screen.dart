import 'package:flutter/material.dart';
import '../models/progress_model.dart';
import 'add_progress_screen.dart';

class ProgressScreen extends StatefulWidget {
  @override
  _ProgressScreenState createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  List<UserProgress> progressHistory = [
    UserProgress(
      date: DateTime.now().subtract(Duration(days: 30)),
      weight: 78.0,
      bodyFat: 15.0,
      maxPushUps: 20,
      maxPullUps: 5,
      maxBenchPress: 60.0,
      maxSquat: 80.0,
      maxDeadlift: 90.0,
      staminaLevel: 6,
      notes: 'Primera medición - Inicio del programa',
    ),
    UserProgress(
      date: DateTime.now().subtract(Duration(days: 15)),
      weight: 76.5,
      bodyFat: 14.0,
      maxPushUps: 25,
      maxPullUps: 7,
      maxBenchPress: 65.0,
      maxSquat: 85.0,
      maxDeadlift: 95.0,
      staminaLevel: 7,
      notes: 'Mejorando fuerza y resistencia notablemente',
    ),
    UserProgress(
      date: DateTime.now(),
      weight: 75.0,
      bodyFat: 12.5,
      maxPushUps: 30,
      maxPullUps: 10,
      maxBenchPress: 70.0,
      maxSquat: 90.0,
      maxDeadlift: 100.0,
      staminaLevel: 8,
      notes: 'Excelente progreso en todas las métricas',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Progreso'),
        backgroundColor: Color(0xFF1A1A1A),
        foregroundColor: Colors.amber,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildProgressSummary(),
          SizedBox(height: 20),
          _buildProgressChart(),
          SizedBox(height: 20),
          Text(
            'Historial de Progreso',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          ...progressHistory.map((progress) => _buildProgressCard(progress)).toList(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddProgressScreen()),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
    );
  }

  Widget _buildProgressSummary() {
    final currentProgress = progressHistory.last;
    final firstProgress = progressHistory.first;
    
    double weightChange = currentProgress.weight - firstProgress.weight;
    double bodyFatChange = currentProgress.bodyFat - firstProgress.bodyFat;
    double strengthChange = currentProgress.maxBenchPress - firstProgress.maxBenchPress;

    return Card(
      color: Color(0xFF2D2D2D),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Resumen del Progreso',
              style: TextStyle(
                color: Colors.amber,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricItem(
                  'Peso', 
                  '${currentProgress.weight} kg', 
                  weightChange < 0 ? '↓ ${weightChange.abs().toStringAsFixed(1)}kg' : '↑ ${weightChange.toStringAsFixed(1)}kg',
                  weightChange < 0 ? Colors.green : Colors.red
                ),
                _buildMetricItem(
                  'Grasa', 
                  '${currentProgress.bodyFat}%', 
                  bodyFatChange < 0 ? '↓ ${bodyFatChange.abs().toStringAsFixed(1)}%' : '↑ ${bodyFatChange.toStringAsFixed(1)}%',
                  bodyFatChange < 0 ? Colors.green : Colors.red
                ),
                _buildMetricItem(
                  'Fuerza', 
                  '${currentProgress.maxBenchPress}kg', 
                  '↑ ${strengthChange.toStringAsFixed(1)}kg',
                  Colors.green
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, String change, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
        Text(
          change,
          style: TextStyle(color: color, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildProgressChart() {
    return Card(
      color: Color(0xFF2D2D2D),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Evolución de Peso',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: progressHistory.length,
                itemBuilder: (context, index) {
                  final progress = progressHistory[index];
                  final percentage = (progress.weight - 70) / 15; // Ajuste para gráfica
                  
                  return Container(
                    width: 60,
                    margin: EdgeInsets.only(right: 10),
                    child: Column(
                      children: [
                        Text(
                          '${progress.weight}kg',
                          style: TextStyle(color: Colors.amber, fontSize: 12),
                        ),
                        Expanded(
                          child: Container(
                            width: 30,
                            child: Stack(
                              children: [
                                Container(
                                  width: 30,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[800],
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    width: 30,
                                    height: 120 * percentage,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Colors.amber, Colors.orange],
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          'S${index + 1}',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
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

  Widget _buildProgressCard(UserProgress progress) {
    return Card(
      color: Color(0xFF2D2D2D),
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(Icons.trending_up, color: Colors.amber),
        title: Text(
          '${progress.date.day}/${progress.date.month}/${progress.date.year}',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Peso: ${progress.weight} kg • Grasa: ${progress.bodyFat}% • Fuerza: ${progress.maxBenchPress}kg',
          style: TextStyle(color: Colors.grey),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.amber),
        onTap: () => _showProgressDetails(progress),
      ),
    );
  }

  void _showProgressDetails(UserProgress progress) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Color(0xFF2D2D2D),
        title: Text('Detalles del Progreso', style: TextStyle(color: Colors.amber)),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailItem('Fecha', '${progress.date.day}/${progress.date.month}/${progress.date.year}'),
              _buildDetailItem('Peso', '${progress.weight} kg'),
              _buildDetailItem('Grasa corporal', '${progress.bodyFat}%'),
              _buildDetailItem('Press banca máximo', '${progress.maxBenchPress} kg'),
              _buildDetailItem('Sentadillas máximo', '${progress.maxSquat} kg'),
              _buildDetailItem('Peso muerto máximo', '${progress.maxDeadlift} kg'),
              _buildDetailItem('Flexiones máximas', '${progress.maxPushUps} repeticiones'),
              _buildDetailItem('Dominadas máximas', '${progress.maxPullUps} repeticiones'),
              _buildDetailItem('Nivel de resistencia', '${progress.staminaLevel}/10'),
              SizedBox(height: 10),
              Text('Notas:', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
              Text(progress.notes, style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cerrar', style: TextStyle(color: Colors.amber)),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey)),
          Text(value, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}