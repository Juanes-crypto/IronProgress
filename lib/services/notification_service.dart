import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin notifications = 
      FlutterLocalNotificationsPlugin();

  // Inicialización básica
  static Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    
    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );
    
    await notifications.initialize(settings);
  }

  // Notificación simple
  static Future<void> showSimpleNotification(String title, String body) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'main_channel',
      'IronProgress Notifications',
      channelDescription: 'Main notification channel',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    
    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );
    
    await notifications.show(
      0,
      title,
      body,
      details,
    );
  }

  // Notificación de entrenamiento
  static Future<void> showWorkoutReminder() async {
    await showSimpleNotification(
      '💪 ¡Hora de Entrenar!', 
      'No olvides tu rutina de hoy en IronProgress'
    );
  }

  // Notificación de progreso
  static Future<void> showProgressNotification() async {
    await showSimpleNotification(
      '📊 Registra tu Progreso', 
      '¡Actualiza tus métricas para ver tu evolución!'
    );
  }
}