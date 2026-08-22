// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:workmanager/workmanager.dart';
// import 'database_helper.dart';
//
// // 1. Define a Unique Background Task Key for your SIH Prototype
// const String syncTaskUniqueKey = "com.sehatsetu.task.offlineSync";
//
// @pragma('vm:entry-point') // Forces the Flutter engine to retain this code for background processing
// void callbackDispatcher() {
//   Workmanager().executeTask((taskName, inputData) async {
//     try {
//       // 2. Open your encrypted local SQLCipher cache database node completely offline
//       final db = await DatabaseHelper.instance.database;
//
//       // 3. Fetch only the patient entries marked with a 'PENDING' status flag
//       final List<Map<String, dynamic>> pendingRecords = await db.query(
//         'patients',
//         where: "sync_status = ?",
//         whereArgs: ['PENDING'],
//       );
//
//       if (pendingRecords.isEmpty) return Future.value(true);
//
//       // 4. Target your running Java Spring Boot network controller endpoint port
//       // 10.0.2.2 maps directly back to your host laptop machine inside standard Android emulators
//       final Uri backendSyncUrl = Uri.parse("http://10.0.2");
//
//       // 5. Compress data rows into an optimized JSON string array and post via a single tiny packet pipe
//       final http.Response response = await http.post(
//         backendSyncUrl,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"records": pendingRecords}),
//       );
//
//       if (response.statusCode == 200) {
//         // 6. If the Java Spring Boot server returns an OK status, update your local flags to prevent duplicate entries
//         await db.update(
//           'patients',
//           {'sync_status': 'COMPLETED'},
//           where: "sync_status = ?",
//           whereArgs: ['PENDING'],
//         );
//       }
//       return Future.value(true);
//     } catch (error) {
//       // If network fails (still in deep 2G blackout), returning false forces Workmanager to retry later
//       return Future.value(false);
//     }
//   });
// }