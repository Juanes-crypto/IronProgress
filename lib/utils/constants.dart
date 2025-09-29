import 'package:flutter/material.dart';

class AppConstants {
  // Colores premium de la app
  static const Color primaryColor = Color(0xFF1A1A1A); // Negro elegante
  static const Color secondaryColor = Color(0xFFFFD700); // Dorado premium
  static const Color accentColor = Color(0xFF00FF7F); // Verde progreso
  static const Color dangerColor = Color(0xFFFF073A); // Rojo intensidad
  
  static const Color textColor = Color(0xFFFFFFFF);
  static const Color textSecondaryColor = Color(0xFFB0B0B0);
  static const Color cardColor = Color(0xFF2D2D2D);
  static const Color scaffoldColor = Color(0xFF1A1A1A);

  // Rutinas predefinidas
  static const List<String> fitnessGoals = [
    'HIPERTROFIA',
    'FUERZA', 
    'ESTÉTICA',
    'RESISTENCIA'
  ];

  static const List<String> trainingTypes = [
    'ISOMÉTRICO',
    'PLIOMÉTRICO', 
    'MIXTO'
  ];

  static const List<String> muscleGroups = [
    'PECHO',
    'ESPALDA',
    'PIERNAS',
    'HOMBROS',
    'BÍCEPS',
    'TRÍCEPS',
    'ABDOMINALES',
    'GLÚTEOS'
  ];
}