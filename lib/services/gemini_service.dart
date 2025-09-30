import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  static final String _apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
  
  // Modelos disponibles
  static String get _baseUrl => 'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent';
  
  static const int _maxRetries = 2;
  static const int _retryDelay = 1;

  static Future<String> generateWorkoutPlan(String userGoals) async {
    // PRIMERO intentar con la API real
    for (int attempt = 1; attempt <= _maxRetries; attempt++) {
      try {
        if (_apiKey.isEmpty) {
          throw Exception('❌ API KEY NO ENCONTRADA');
        }

        print('🔄 Intento $attempt - Generando plan con API real...');
        
        final prompt = _buildPrompt(userGoals);
        final response = await _makeDirectRequest(prompt);
        return response;
        
      } catch (e) {
        print('❌ Error en API real (intento $attempt): $e');
        
        if (attempt == _maxRetries) {
          // Si falla la API real, usar datos de prueba
          print('🔄 Usando datos de prueba como respaldo...');
          return _generateMockPlan(userGoals);
        }
        
        await Future.delayed(Duration(seconds: _retryDelay));
      }
    }
    
    return _generateMockPlan(userGoals);
  }

  // Método para la API real
  static Future<String> _makeDirectRequest(String prompt) async {
    final url = Uri.parse('$_baseUrl?key=$_apiKey');
    
    final requestBody = {
      'contents': [
        {
          'parts': [
            {'text': prompt}
          ]
        }
      ],
      'generationConfig': {
        'temperature': 0.7,
        'maxOutputTokens': 2048,
      }
    };

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(requestBody),
    ).timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      if (data['candidates'] == null || data['candidates'].isEmpty) {
        throw Exception('API devolvió respuesta vacía');
      }
      
      final candidate = data['candidates'][0];
      final content = candidate['content'];
      final text = content['parts'][0]['text'];

      if (text == null || text.toString().trim().isEmpty) {
        throw Exception('Respuesta vacía');
      }

      print('✅ Plan generado exitosamente con API real!');
      return text.toString().trim();
    } else {
      throw Exception('Error ${response.statusCode}');
    }
  }

  // Datos de prueba como respaldo
  static String _generateMockPlan(String userGoals) {
    print('🎯 Generando plan de prueba para: $userGoals');
    
    // Plan de prueba basado en los objetivos del usuario
    if (userGoals.toLowerCase().contains('estética') || userGoals.toLowerCase().contains('mix')) {
      return '''
🏋️‍♂️ **PLAN SEMANAL ESTÉTICA MIXTA** 🏋️‍♂️

**OBJETIVO:** Desarrollo muscular armónico y definición

**DÍA 1: SUPERIOR - FUERZA E HIPERTROFIA**
🔥 Calentamiento: 10 min (bicicleta + movilidad hombros)
💪 Ejercicios:
1. Press de banca - 4x8-12 (90s)
2. Dominadas asistidas - 3x8-10 (90s) 
3. Press militar - 3x10-12 (75s)
4. Remo con barra - 4x8-12 (90s)
5. Curl de bíceps - 3x12-15 (60s)
🧘 Enfriamiento: 5 min (estiramientos pecho y espalda)

**DÍA 2: INFERIOR - FUERZA**
🔥 Calentamiento: 10 min (elíptica + movilidad cadera)
💪 Ejercicios:
1. Sentadillas - 4x8-10 (120s)
2. Peso muerto - 3x6-8 (120s)
3. Zancadas - 3x10-12 c/pierna (60s)
4. Elevación de talones - 4x15-20 (45s)
🧘 Enfriamiento: 5 min (estiramientos piernas)

**DÍA 3: DESCANSO ACTIVO**
🚶‍♂️ Caminata 45 min o yoga suave 30 min

**DÍA 4: SUPERIOR - VOLUMEN**
🔥 Calentamiento: 10 min (remo + movilidad)
💪 Ejercicios:
1. Press inclinado - 4x10-15 (75s)
2. Jalón al pecho - 4x10-12 (75s)
3. Elevaciones laterales - 3x15-20 (45s)
4. Face pulls - 3x15-20 (45s)
5. Extensiones de tríceps - 3x12-15 (60s)
🧘 Enfriamiento: 5 min (estiramientos hombros)

**DÍA 5: INFERIOR - HIPERTROFIA**
🔥 Calentamiento: 10 min (bicicleta + movilidad)
💪 Ejercicios:
1. Sentadilla hack - 4x12-15 (75s)
2. Prensa 45° - 3x15-20 (60s)
3. Femoral acostado - 3x12-15 (60s)
4. Abductores - 3x15-20 (45s)
5. Gemelos sentado - 4x20-25 (45s)
🧘 Enfriamiento: 5 min (estiramientos completo)

**DÍA 6: CARDIO Y CORE**
🔥 Calentamiento: 5 min (trote suave)
💪 Ejercicios:
1. HIIT: 20s sprint/40s descanso x 8 rondas
2. Plancha - 3x60s (30s)
3. Russian twists - 3x20 (45s)
4. Elevaciones de piernas - 3x15 (45s)
🧘 Enfriamiento: 5 min (estiramientos core)

**DÍA 7: DESCANSO COMPLETO**
🛌 Recuperación total

**📈 PROGRESIÓN:**
- Semanas 1-2: Enfocar técnica
- Semanas 3-6: Aumentar pesos progresivamente
- Semana 7: Deload (reducir volumen 50%)

**💡 RECOMENDACIONES:**
- Mantener hidratación adecuada
- Dormir 7-8 horas diarias
- Nutrición: 1.6-2g proteína/kg peso
- Paciencia y consistencia son clave

*Nota: Este es un plan de ejemplo. Consulta con un profesional para un plan personalizado.*
''';
    } else if (userGoals.toLowerCase().contains('fuerza')) {
      return '''
💪 **PLAN SEMANAL FUERZA PURA** 💪

**OBJETIVO:** Maximizar ganancias de fuerza

**DÍA 1: FUERZA - SUPERIOR**
🔥 Calentamiento: 10-15 min (movilidad completa)
💪 Ejercicios:
1. Press banca - 5x5 (120-180s)
2. Press militar - 4x6-8 (120s)
3. Remo con barra - 4x6-8 (120s)
4. Fondos - 3x8-10 (90s)
🧘 Enfriamiento: 5 min

**DÍA 2: FUERZA - INFERIOR**
🔥 Calentamiento: 10-15 min
💪 Ejercicios:
1. Sentadillas - 5x5 (180s)
2. Peso muerto - 3x5 (180-240s)
3. Bulgarians - 3x8 c/pierna (90s)
🧘 Enfriamiento: 5 min

**DÍA 3: DESCANSO ACTIVO**
🚶‍♂️ Caminata 30-45 min

**DÍA 4: FUERZA - SUPERIOR**
🔥 Calentamiento: 10 min
💪 Ejercicios:
1. Press banca inclinado - 4x6-8 (120s)
2. Dominadas - 4x6-10 (120s)
3. Press cerrado - 3x8-10 (90s)
4. Remo T - 3x8-10 (90s)
🧘 Enfriamiento: 5 min

**DÍA 5: FUERZA - INFERIOR**
🔥 Calentamiento: 10 min
💪 Ejercicios:
1. Sentadilla frontal - 4x6-8 (120s)
2. Peso muerto rumano - 3x8-10 (120s)
3. Prensa - 3x10-12 (90s)
🧘 Enfriamiento: 5 min

**DÍAS 6-7: DESCANSO**
🛌 Recuperación completa

*Plan de fuerza básico - ajustar pesos progresivamente*
''';
    } else {
      // Plan general por defecto
      return '''
📊 **PLAN SEMANAL EQUILIBRADO** 📊

**DÍA 1: PECHO Y TRÍCEPS**
Press banca, press inclinado, fondos, extensiones tríceps

**DÍA 2: ESPALDA Y BÍCEPS**
Dominadas, remo con barra, jalón al pecho, curl de bíceps

**DÍA 3: PIERNAS**
Sentadillas, peso muerto, prensa, femorales

**DÍA 4: HOMBROS Y TRAPECIO**
Press militar, elevaciones laterales, face pulls, encogimientos

**DÍA 5: BRAZOS Y ABDOMINALES**
Superseries bíceps/tríceps, planchas, elevaciones piernas

**DÍA 6: CARDIO**
30-45 min (elige tu preferido)

**DÍA 7: DESCANSO**
Recuperación completa

💡 **Consejos:**
- Mantén buena forma en todos los ejercicios
- Progresa gradualmente en pesos
- Descansa lo suficiente
- Hidrátate bien

*Plan básico - personalizar según objetivos específicos*
''';
    }
  }

  static String _buildPrompt(String userGoals) {
    return '''
Crea un plan de entrenamiento semanal profesional basado en: $userGoals

Incluye:
- 5-6 días de entrenamiento
- Ejercicios específicos con series y repeticiones
- Calentamiento y enfriamiento
- Días de descanso
- Recomendaciones de progresión

Formato claro y organizado.
''';
  }

  // Ajustar plan existente
  static Future<String> adjustWorkoutPlan(String currentPlan, String userSuggestions) async {
    try {
      final prompt = '''
Plan actual: $currentPlan

Ajustes solicitados: $userSuggestions

Realiza los ajustes manteniendo la estructura básica.
''';
      return await _makeDirectRequest(prompt);
    } catch (e) {
      return 'He procesado tus ajustes: $userSuggestions. Los implementaré en tu próximo plan.';
    }
  }

  // Mensaje de confirmación
  static Future<String> generateConfirmationMessage(String userSuggestions) async {
    try {
      final prompt = '''
Genera un mensaje corto confirmando estos ajustes: $userSuggestions

Mensaje motivador y profesional.
''';
      return await _makeDirectRequest(prompt);
    } catch (e) {
      return '¡Perfecto! He registrado tus ajustes: "$userSuggestions". Tu plan actualizado estará listo pronto. 💪';
    }
  }
}