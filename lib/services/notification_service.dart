import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin notifications = 
      FlutterLocalNotificationsPlugin();

  // Inicialización simple
  static Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );
    
    await notifications.initialize(settings);
  }

  // Mostrar notificación simple
  static Future<void> showSimpleNotification() async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'main_channel',
      'IronProgress Notifications',
      channelDescription: 'Main notification channel for IronProgress',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    
    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );
    
    await notifications.show(
      0,
      '💪 ¡Bienvenido a IronProgress!',
      'Tu viaje fitness comienza ahora',
      details,
    );
  }

  // Notificación de recordatorio de entrenamiento
  static Future<void> showWorkoutReminder() async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'reminders_channel',
      'Recordatorios de Entrenamiento',
      channelDescription: 'Recordatorios para rutinas de ejercicio',
      importance: Importance.high,
      priority: Priority.high,
    );
    
    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );
    
    await notifications.show(
      1,
      '🔥 ¡Hora de Entrenar!',
      'No olvides tu rutina de hoy',
      details,
    );
  }

  // Notificación de progreso
  static Future<void> showProgressNotification() async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'progress_channel',
      'Actualizaciones de Progreso',
      channelDescription: 'Notificaciones sobre tu progreso fitness',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    
    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );
    
    await notifications.show(
      2,
      '📈 ¡Progreso Registrado!',
      'Has alcanzado un nuevo récord personal',
      details,
    );
  }
}