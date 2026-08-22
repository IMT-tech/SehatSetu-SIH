import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'telemedicine_call_screen.dart';

class PatientRegistrationScreen extends StatefulWidget {
  const PatientRegistrationScreen({super.key});

  @override
  State<PatientRegistrationScreen> createState() => _PatientRegistrationScreenState();
}

class _PatientRegistrationScreenState extends State<PatientRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  // Custom Form Tracking Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _abhaController = TextEditingController();
  final TextEditingController _symptomsController = TextEditingController();

  String _selectedTriage = 'LOW'; // Default triage emergency rating

  // Step 5 Logic Node: Writes data directly to the local storage, bypassing the cloud
  Future<void> _savePatientOffline() async {
    if (_formKey.currentState!.validate()) {
      final db = await DatabaseHelper.instance.database;

      // Package form metrics into a clean dictionary map
      final Map<String, dynamic> patientData = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(), // Local Unique ID
        'name': _nameController.text.trim(),
        'age': int.parse(_ageController.text.trim()),
        'abha_id': _abhaController.text.trim(),
        'symptoms': _symptomsController.text.trim(),
        'triage_status': _selectedTriage,
        'sync_status': 'PENDING' // Flags the worker engine to auto-sync this block later
      };

      // Execute insert command completely offline
      await db.insert('patients', patientData);

      // Flash a confirmation message to the ASHA worker interface screen
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Profile Saved Securely on Device (Offline Cached)'),
            backgroundColor: Colors.green,
          ),
        );
        _formKey.currentState!.reset(); // Empty fields for the next patient intake
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SehatSetu · Offline Patient Intake'),
        backgroundColor: const Color(0xFF8B0000), // High impact deep crimson styling
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: String.fromEnvironment('locale') == 'punjabi' ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nabha Rural Health Enrollment',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text('Data written here requires zero internet data traffic.', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 20),

                // Name Input Field
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Patient Full Name', border: OutlineInputBorder()),
                  validator: (value) => value!.isEmpty ? 'Please input registration name' : null,
                ),
                const SizedBox(height: 15),

                // Age Input Field
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Age', border: OutlineInputBorder()),
                  validator: (value) => value!.isEmpty ? 'Input numerical age' : null,
                ),
                const SizedBox(height: 15),

                // ABHA National Digital ID Field
                TextFormField(
                  controller: _abhaController,
                  decoration: const InputDecoration(labelText: '14-Digit ABHA ID (Optional)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 15),

                // Symptoms Text Field (Where your Step 3 Punjabi Voice Output will write data)
                TextFormField(
                  controller: _symptomsController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Symptom Mapping Notes (Voice Translated Punjabi Input)',
                    border: OutlineInputBorder(),
                    hintText: 'e.g., Chest tightness for 2 hours...',
                  ),
                ),
                const SizedBox(height: 15),

                // Triage Urgency Dropdown selector
                DropdownButtonFormField<String>(
                  value: _selectedTriage,
                  decoration: const InputDecoration(labelText: 'Triage Severity Level', border: OutlineInputBorder()),
                  items: ['LOW', 'MODERATE', 'HIGH', 'CRITICAL'].map((String priority) {
                    return DropdownMenuItem<String>(value: priority, child: Text(priority));
                  }).toList(),
                  onChanged: (value) => setState(() => _selectedTriage = value!),
                ),
                const SizedBox(height: 25),

                // Primary Execution Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _savePatientOffline,
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8B0000)),
                    child: const Text('Save Patient Profile Locally', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Directs the view controller to push the Telemedicine screen canvas forward
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TelemedicineCallScreen(
                            patientName: _nameController.text.isEmpty ? "Unknown Patient" : _nameController.text.trim(),
                            triageStatus: _selectedTriage,
                          ),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF8B0000), width: 2),
                    ),
                    icon: const Icon(Icons.video_call, color: Color(0xFF8B0000)),
                    label: const Text(
                        'Initiate 2G Emergency Video Call',
                        style: TextStyle(color: Color(0xFF8B0000), fontSize: 16, fontWeight: FontWeight.bold)
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}