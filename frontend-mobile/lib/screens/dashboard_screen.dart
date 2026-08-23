import 'package:flutter/material.dart';
import 'doctor_profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color primaryTeal = Color(0xFF2FA99A);
  static const Color backgroundColor = Color(0xFFE5F3F0);
  static const Color blue = Color(0xFF2F80C4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),

              // Top navigation row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 30,
                      color: Colors.black87,
                    ),
                  ),
                  const Icon(
                    Icons.account_circle,
                    size: 42,
                    color: Colors.black,
                  ),
                ],
              ),

              const SizedBox(height: 8),

              const Text(
                'Hi name, welcome back',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 32),

              // Search doctor button
              _DashboardButton(
                text: 'Search doctor',
                icon: Icons.search,
                onTap: () {
                    Navigator.push(
                            context,
                            MaterialPageRoute(
                            builder: (context) => const DoctorProfileScreen(),
                        ),
                    );
                  
                },
              ),

              const SizedBox(height: 10),

              // Doctor illustration
              const Expanded(
                child: Center(
                  child: _DoctorIllustration(),
                ),
              ),

              // My appointments
              _DashboardButton(
                text: 'My Appointments',
                onTap: () {
                  // TODO: Navigate to appointments screen
                },
              ),

              const SizedBox(height: 14),

              // Past and Upcoming
              Row(
                children: [
                  Expanded(
                    child: _SmallButton(
                      text: 'Past',
                      onTap: () {
                        // TODO: Show past appointments
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SmallButton(
                      text: 'Upcoming',
                      onTap: () {
                        // TODO: Show upcoming appointments
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              _DashboardButton(
                text: 'Emergency care',
                onTap: () {
                  // TODO: Emergency care screen
                },
              ),

              const SizedBox(height: 12),

              _DashboardButton(
                text: 'Health History',
                onTap: () {
                  // TODO: Health history screen
                },
              ),

              const SizedBox(height: 20),

              _DashboardButton(
                text: '🔔 Notifications',
                onTap: () {
                  // TODO: Notifications screen
                },
              ),

              const SizedBox(height: 55),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onTap;

  const _DashboardButton({
    required this.text,
    required this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(13),
        onTap: onTap,
        child: Ink(
          height: 52,
          decoration: BoxDecoration(
            color: DashboardScreen.primaryTeal,
            borderRadius: BorderRadius.circular(13),
            boxShadow: const [
              BoxShadow(
                color: Color(0x55000000),
                offset: Offset(0, 7),
                blurRadius: 3,
              ),
            ],
          ),
          child: Center(
            child: icon != null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon,
                        size: 27,
                        color: Colors.black87,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        text,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  )
                : Text(
                    text,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _SmallButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _SmallButton({
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Ink(
          height: 57,
          decoration: BoxDecoration(
            color: DashboardScreen.blue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DoctorIllustration extends StatelessWidget {
  const _DoctorIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          Container(
            width: 155,
            height: 155,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.65),
            ),
          ),

          // Magnifying glass
          Transform.rotate(
            angle: -0.55,
            child: Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.grey.shade600,
                  width: 7,
                ),
                color: const Color(0xFFB9E8C6),
              ),
              child: const Center(
                child: Icon(
                  Icons.medical_services_outlined,
                  size: 52,
                  color: Color(0xFF555555),
                ),
              ),
            ),
          ),

          // Handle of magnifying glass
          Positioned(
            right: 35,
            bottom: 3,
            child: Transform.rotate(
              angle: -0.55,
              child: Container(
                width: 20,
                height: 67,
                decoration: const BoxDecoration(
                  color: Color(0xFF555555),
                  borderRadius: BorderRadius.all(
                    Radius.circular(5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}