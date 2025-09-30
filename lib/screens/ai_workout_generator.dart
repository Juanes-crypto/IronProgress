import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../services/gemini_service.dart';

class AIWorkoutGenerator extends StatefulWidget {
  @override
  _AIWorkoutGeneratorState createState() => _AIWorkoutGeneratorState();
}

class _AIWorkoutGeneratorState extends State<AIWorkoutGenerator> {
  final TextEditingController _goalsController = TextEditingController();
  bool _isLoading = false;
  String _generatedPlan = '';
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _checkApiKey(); // Verificar API key al iniciar
  }

  // Verificar si la API key está cargada
  void _checkApiKey() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    if (apiKey.isEmpty) {
      setState(() {
        _errorMessage = '❌ ERROR: API Key no encontrada. Verifica tu archivo .env';
      });
      print('❌ API KEY NO ENCONTRADA EN .env');
    } else {
      print('✅ API Key encontrada: ${apiKey.substring(0, 10)}...');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      appBar: AppBar(
        title: Text('Generador IA de Rutinas'),
        backgroundColor: Color(0xFF1A1A1A),
        foregroundColor: Colors.amber,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Header
            _buildHeader(),
            SizedBox(height: 20),
            
            // Campo de entrada
            _buildInputSection(),
            SizedBox(height: 20),
            
            // Estado de carga
            if (_isLoading) _buildLoadingSection(),
            
            // Resultado
            if (_generatedPlan.isNotEmpty) _buildResultSection(),
            
            // Error
            if (_errorMessage.isNotEmpty) _buildErrorSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Icon(Icons.auto_awesome, size: 60, color: Colors.amber),
        SizedBox(height: 10),
        Text(
          'Generador de Rutinas IA',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Describe tus objetivos y la IA creará tu plan personalizado',
          style: TextStyle(color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildInputSection() {
    return Card(
      color: Color(0xFF2D2D2D),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _goalsController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Ej: "Quiero ganar masa muscular, tengo 4 días a la semana, soy intermedio, acceso a gimnasio completo, me gusta entrenar pecho y espalda"',
                hintStyle: TextStyle(color: Colors.grey),
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.amber),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.amber),
                ),
                labelText: 'Tus objetivos de entrenamiento',
                labelStyle: TextStyle(color: Colors.amber),
              ),
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: _isLoading ? null : _generatePlan,
              child: _isLoading 
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text('Generando...'),
                      ],
                    )
                  : Text('Generar Plan con IA'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                minimumSize: Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingSection() {
    return Card(
      color: Color(0xFF2D2D2D),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CircularProgressIndicator(color: Colors.amber),
            SizedBox(height: 20),
            Text(
              'La IA está creando tu plan personalizado...',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              '💪 Analizando tus objetivos...\n🏋️‍♂️ Diseñando ejercicios...\n📊 Optimizando tu rutina...',
              style: TextStyle(color: Colors.grey, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultSection() {
    return Expanded(
      child: Column(
        children: [
          Card(
            color: Colors.green.withOpacity(0.1),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '¡Plan generado exitosamente!',
                      style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: Card(
              color: Color(0xFF2D2D2D),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Text(
                    _generatedPlan,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Plan guardado en tus rutinas'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  child: Text('Guardar Plan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: _clearPlan,
                  child: Text('Generar Otro'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.amber,
                    side: BorderSide(color: Colors.amber),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildErrorSection() {
    return Card(
      color: Colors.red.withOpacity(0.1),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.error, color: Colors.red),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                _errorMessage,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _generatePlan() async {
    if (_goalsController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Por favor describe tus objetivos de entrenamiento';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _generatedPlan = '';
    });

    try {
      print('🚀 Iniciando generación de plan...');
      final plan = await GeminiService.generateWorkoutPlan(_goalsController.text);
      setState(() {
        _generatedPlan = plan;
        _isLoading = false;
      });
      print('✅ Plan generado exitosamente!');
    } catch (e) {
      setState(() {
        _errorMessage = 'Error: $e';
        _isLoading = false;
      });
      print('❌ Error al generar plan: $e');
    }
  }

  void _clearPlan() {
    setState(() {
      _generatedPlan = '';
      _goalsController.clear();
      _errorMessage = '';
    });
  }
}