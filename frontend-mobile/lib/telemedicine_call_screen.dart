import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart'; // Ensure correct package binding
import 'webrtc_low_bandwidth_engine.dart';

class TelemedicineCallScreen extends StatefulWidget {
  final String patientName;
  final String triageStatus;

  const TelemedicineCallScreen({
    super.key,
    required this.patientName,
    required this.triageStatus,
  });

  @override
  State<TelemedicineCallScreen> createState() => _TelemedicineCallScreenState();
}

class _TelemedicineCallScreenState extends State<TelemedicineCallScreen> {
  final LowBandwidthVideoEngine _videoEngine = LowBandwidthVideoEngine();
  bool _isCallActive = false;
  bool _isLowDataMode = true;

  @override
  void initState() {
    super.initState();
    _videoEngine.initializeMediaStreams();
  }

  @override
  void dispose() {
    _videoEngine.localRenderer.dispose();
    _videoEngine.remoteRenderer.dispose();
    super.dispose();
  }

  void _toggleCall() {
    setState(() {
      _isCallActive = !_isCallActive;
      if (_isCallActive) {
        _videoEngine.createLowBandwidthOffer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Consultation: ${widget.patientName}'),
        backgroundColor: const Color(0xFF8B0000),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // 1. Status Indicator Bar
          Container(
            color: _isLowDataMode ? Colors.amber : Colors.green,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              children: [
                Icon(_isLowDataMode ? Icons.network_check : Icons.signal_cellular_4_bar, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _isLowDataMode
                        ? '2G/3G Dynamic Mode Active: Capped at 50 Kbps (160p @ 8FPS)'
                        : 'High-Bandwidth Network Detected',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),

          // 2. Video Feed Canvas Containers
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Stack(
                children: [
                  // Remote Doctor Feed Placeholder
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF8B0000), width: 2),
                    ),
                    child: _isCallActive
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      // 💡 FIXED: Removed objectFit parameter entirely to comply with WebRTC syntax
                      child: RTCVideoView(_videoEngine.remoteRenderer),
                    )
                        : const Center(
                      child: Text(
                        'Nabha Civil Hospital Hub\nWaiting to Connect...',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ),
                  ),

                  // Local Patient Feed Thumbnail Overlay
                  Positioned(
                    right: 16,
                    bottom: 16,
                    width: 110,
                    height: 150,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        // 💡 FIXED: Removed objectFit parameter entirely
                        child: RTCVideoView(_videoEngine.localRenderer, mirror: true),
                      ),
                    ),
                  ),

                  // Local Triage Severity Badge Indicator
                  Positioned(
                    left: 16,
                    top: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'TRIAGE: ${widget.triageStatus}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Live Supply Chain Checking Drawer Panel Widget Layout
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.inventory, color: Colors.blueAccent),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Sub-Center 04 Live Inventory Proxy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      SizedBox(height: 2),
                      Text('Active interceptor monitors unfillable generic stock entries.', style: TextStyle(color: Colors.white54, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 4. Control Taskbar Action Buttons
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.grey[700],
                  child: const IconButton(icon: Icon(Icons.mic, color: Colors.white), onPressed: null),
                ),

                GestureDetector(
                  onTap: _toggleCall,
                  child: CircleAvatar(
                    radius: 34,
                    backgroundColor: _isCallActive ? Colors.red : Colors.green,
                    child: Icon(_isCallActive ? Icons.call_end : Icons.call, color: Colors.white, size: 28),
                  ),
                ),

                GestureDetector(
                  onTap: () => setState(() => _isLowDataMode = !_isLowDataMode),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: _isLowDataMode ? Colors.amber : Colors.grey[700],
                    child: const Icon(Icons.bolt, color: Colors.white),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
