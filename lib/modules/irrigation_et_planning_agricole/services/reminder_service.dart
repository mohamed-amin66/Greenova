// Rappels locaux - Module 6
//
// Les rappels sont programmés sur le téléphone (AlarmManager via
// flutter_local_notifications) : ils sonnent sans connexion Internet, même
// application fermée, et sont reprogrammés après un redémarrage du téléphone.
//
// Les rythmes « tous les N jours » n'existent pas nativement dans Android :
// on programme donc chaque occurrence individuellement sur une fenêtre glissante
// (30 jours, 60 rappels au maximum), recalculée à chaque ouverture de l'app et
// à chaque modification d'un programme.

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../models/irrigation_models.dart';
import 'recurrence.dart';

/// Un rappel à programmer.
class ReminderSlot {
  const ReminderSlot({required this.id, required this.fireAt, required this.occurrence, required this.schedule});

  final int id;
  final DateTime fireAt;
  final DateTime occurrence;
  final IrrigationSchedule schedule;

  String get title => 'Irrigation · ${schedule.plotName}';

  String get body {
    final when = schedule.reminderMinutesBefore == 0
        ? 'Maintenant'
        : 'Dans ${schedule.reminderMinutesBefore} min (${schedule.timeLabel})';
    final crop = schedule.cropName.isEmpty ? '' : ' · ${schedule.cropName}';
    return '$when : ${schedule.durationMinutes} min, ~${schedule.waterLitres.round()} L$crop';
  }
}

/// Plage d'identifiants réservée aux rappels d'irrigation.
const reminderIdBase = 6000;
const reminderWindowDays = 30;
const maxReminders = 60;

/// Calcule les rappels à programmer (fonction pure, testée unitairement).
List<ReminderSlot> planReminders(
  List<IrrigationSchedule> schedules,
  DateTime now, {
  int windowDays = reminderWindowDays,
  int max = maxReminders,
}) {
  final until = now.add(Duration(days: windowDays));
  final slots = <ReminderSlot>[];
  for (final s in schedules.where((s) => s.isActive)) {
    // On démarre un peu avant « maintenant » pour garder un rappel dont
    // l'heure de déclenchement est future alors que l'arrosage approche.
    final from = now.subtract(Duration(minutes: s.reminderMinutesBefore));
    for (final at in occurrencesBetween(s, from, until)) {
      final fireAt = at.subtract(Duration(minutes: s.reminderMinutesBefore));
      if (fireAt.isAfter(now)) {
        slots.add(ReminderSlot(id: 0, fireAt: fireAt, occurrence: at, schedule: s));
      }
    }
  }
  slots.sort((a, b) => a.fireAt.compareTo(b.fireAt));
  final kept = slots.take(max).toList();
  return [
    for (var i = 0; i < kept.length; i++)
      ReminderSlot(id: reminderIdBase + i, fireAt: kept[i].fireAt, occurrence: kept[i].occurrence, schedule: kept[i].schedule),
  ];
}

abstract class IrrigationReminders {
  Future<void> init();

  /// Demande l'autorisation d'afficher des notifications (Android 13+).
  Future<bool> requestPermission();

  /// Les notifications sont-elles autorisées ?
  Future<bool> isPermitted();

  /// Remplace tous les rappels d'irrigation programmés. Retourne leur nombre.
  Future<int> reschedule(List<IrrigationSchedule> schedules, DateTime now);

  /// Affiche immédiatement une notification de test.
  Future<void> showTest();

  /// Plateforme capable d'envoyer des rappels (faux sur le web).
  bool get supported;
}

class LocalNotificationReminders implements IrrigationReminders {
  LocalNotificationReminders({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _ready = false;

  static const _channel = AndroidNotificationDetails(
    'greenova_irrigation',
    'Rappels d\'irrigation',
    channelDescription: 'Rappels des arrosages programmés dans Greenova',
    importance: Importance.high,
    priority: Priority.high,
    category: AndroidNotificationCategory.reminder,
  );

  static const _details = NotificationDetails(
    android: _channel,
    iOS: DarwinNotificationDetails(),
  );

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  @override
  bool get supported => !kIsWeb;

  @override
  Future<void> init() async {
    if (_ready || !supported) return;
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    try {
      await _plugin.initialize(settings);
      _ready = true;
    } catch (e) {
      debugPrint('Rappels indisponibles : $e');
    }
  }

  @override
  Future<bool> requestPermission() async {
    await init();
    if (!_ready) return false;
    try {
      final android = _android;
      if (android != null) {
        final granted = await android.requestNotificationsPermission() ?? false;
        // Alarmes exactes (Android 12+) : sans elles, Android peut décaler un rappel de quelques minutes.
        if (granted && !(await android.canScheduleExactNotifications() ?? true)) {
          await android.requestExactAlarmsPermission();
        }
        return granted;
      }
      final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      return await ios?.requestPermissions(alert: true, sound: true) ?? false;
    } catch (e) {
      debugPrint('Permission de notification : $e');
      return false;
    }
  }

  @override
  Future<bool> isPermitted() async {
    await init();
    if (!_ready) return false;
    try {
      final android = _android;
      if (android != null) return await android.areNotificationsEnabled() ?? false;
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<int> reschedule(List<IrrigationSchedule> schedules, DateTime now) async {
    await init();
    if (!_ready) return 0;
    try {
      final pending = await _plugin.pendingNotificationRequests();
      for (final p in pending) {
        if (p.id >= reminderIdBase && p.id < reminderIdBase + 1000) {
          await _plugin.cancel(p.id);
        }
      }
      final exact = await _android?.canScheduleExactNotifications() ?? false;
      final mode = exact ? AndroidScheduleMode.exactAllowWhileIdle : AndroidScheduleMode.inexactAllowWhileIdle;
      final slots = planReminders(schedules, now);
      for (final slot in slots) {
        await _plugin.zonedSchedule(
          slot.id,
          slot.title,
          slot.body,
          // Rappels ponctuels : un instant UTC suffit, quel que soit le fuseau du téléphone.
          tz.TZDateTime.from(slot.fireAt, tz.UTC),
          _details,
          androidScheduleMode: mode,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
          payload: slot.schedule.id,
        );
      }
      return slots.length;
    } catch (e) {
      debugPrint('Programmation des rappels : $e');
      return 0;
    }
  }

  @override
  Future<void> showTest() async {
    await init();
    if (!_ready) return;
    await _plugin.show(
      reminderIdBase + 999,
      'Greenova · Irrigation',
      'Les rappels d\'arrosage fonctionnent sur ce téléphone.',
      _details,
    );
  }
}

/// Implémentation silencieuse (tests, web).
class NoopReminders implements IrrigationReminders {
  NoopReminders({this.permitted = false, this.supported = false});

  bool permitted;
  @override
  final bool supported;
  int rescheduleCalls = 0;
  int lastCount = 0;
  List<IrrigationSchedule> lastSchedules = const [];

  @override
  Future<void> init() async {}

  @override
  Future<bool> requestPermission() async => permitted = supported;

  @override
  Future<bool> isPermitted() async => permitted;

  @override
  Future<int> reschedule(List<IrrigationSchedule> schedules, DateTime now) async {
    rescheduleCalls++;
    lastSchedules = schedules;
    lastCount = planReminders(schedules, now).length;
    return lastCount;
  }

  @override
  Future<void> showTest() async {}
}
