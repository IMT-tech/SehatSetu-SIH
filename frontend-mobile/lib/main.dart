import 'package:flutter/material.dart';
import 'package:background_fetch/background_fetch.dart';
import 'patient_registration_screen.dart';
import 'database_helper.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

// This background event handler wakes up automatically on a 2G/3G network pulse
@pragma('vm:entry-point')
void backgroundFetchHeadlessTask(HeadlessTask task) async {
  String taskId = task.taskId;
  bool isTimeout = task.timeout;
  if (isTimeout) {
    BackgroundFetch.finish(taskId);
    return;
  }

  try {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> pendingRecords = await db.query(
      'patients',
      where: "sync_status = ?",
      whereArgs: ['PENDING'],
    );

    if (pendingRecords.isNotEmpty) {
      final Uri backendSyncUrl = Uri.parse("http://10.0.2");
      final response = await http.post(
        backendSyncUrl,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"records": pendingRecords}),
      );

      if (response.statusCode == 200) {
        await db.update(
          'patients',
          {'sync_status': 'COMPLETED'},
          where: "sync_status = ?",
          whereArgs: ['PENDING'],
        );
      }
    }
  } catch (_) {}
  BackgroundFetch.finish(taskId);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SehatSetuApp());

  // Register headless task wrapper for background processing
  BackgroundFetch.registerHeadlessTask(backgroundFetchHeadlessTask);
}

class SehatSetuApp extends StatefulWidget {
  const SehatSetuApp({super.key});

  @override
  State<SehatSetuApp> createState() => _SehatSetuAppState();
}

class _SehatSetuAppState extends State<SehatSetuApp> {
  @override
  void initState() {
    super.initState();
    initPlatformState();
  }

  Future<void> initPlatformState() async {
    // Configure background task constraints to execute every 15 minutes over 2G/3G cells
    int status = await BackgroundFetch.configure(BackgroundFetchConfig(
      minimumFetchInterval: 15,
      stopOnTerminate: false,
      enableHeadless: true,
      requiresBatteryNotLow: false,
      requiresCharging: false,
      requiresStorageNotLow: false,
      requiresDeviceIdle: false,
      requiredNetworkType: NetworkType.ANY, // Fires on any weak data spike!
    ), (String taskId) async {
      BackgroundFetch.finish(taskId);
    }, (String taskId) async {
      BackgroundFetch.finish(taskId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SehatSetu Telemedicine',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B0000)),
        useMaterial3: true,
      ),
      home: const PatientRegistrationScreen(),
    );
  }
}