import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class TimezoneSetup {
  static Future<void> initializeTimezone() async {
    // Para web, no necesitamos configuración de timezone compleja
    // Las notificaciones funcionarán con la hora local del dispositivo
  }
}