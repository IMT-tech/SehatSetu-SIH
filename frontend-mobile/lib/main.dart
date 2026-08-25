import 'dart:convert';
import 'screens/dashboard_screen.dart';

import 'package:background_fetch/background_fetch.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'database_helper.dart';
import 'screens/login_screen.dart';

// This background event handler handles pending patient data
// when the app is running a background fetch task.
@pragma('vm:entry-point')
void backgroundFetchHeadlessTask(HeadlessTask task) async {
  final String taskId = task.taskId;
  final bool isTimeout = task.timeout;

  if (isTimeout) {
    BackgroundFetch.finish(taskId);
    return;
  }

  try {
    final db = await DatabaseHelper.instance.database;

    final List<Map<String, dynamic>> pendingRecords = await db.query(
      'patients',
      where: 'sync_status = ?',
      whereArgs: ['PENDING'],
    );

    if (pendingRecords.isNotEmpty) {
      final Uri backendSyncUrl = Uri.parse('http://10.0.2');

      final response = await http.post(
        backendSyncUrl,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'records': pendingRecords,
        }),
      );

      if (response.statusCode == 200) {
        await db.update(
          'patients',
          {
            'sync_status': 'COMPLETED',
          },
          where: 'sync_status = ?',
          whereArgs: ['PENDING'],
        );
      }
    }
  } catch (_) {
    // Prevent the background task from crashing the app.
  }

  BackgroundFetch.finish(taskId);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Register background processing before starting the app.
  BackgroundFetch.registerHeadlessTask(backgroundFetchHeadlessTask);

  runApp(const SehatSetuApp());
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
    await BackgroundFetch.configure(
      BackgroundFetchConfig(
        minimumFetchInterval: 15,
        stopOnTerminate: false,
        enableHeadless: true,
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresStorageNotLow: false,
        requiresDeviceIdle: false,
        requiredNetworkType: NetworkType.ANY,
      ),
      (String taskId) async {
        BackgroundFetch.finish(taskId);
      },
      (String taskId) async {
        BackgroundFetch.finish(taskId);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SehatSetu Telemedicine',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2FA99A),
        ),
      ),

      // Authentication UI starts first.
      home: const LoginScreen(),
    );
  }
}