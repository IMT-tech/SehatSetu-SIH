import 'package:flutter/material.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  static const Color primaryTeal = Color(0xFF2FA99A);
  static const Color backgroundColor = Color(0xFFE5F3F0);
  static const Color cardColor = Color(0xFFD0D0D2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 10,
            ),
            child: Column(
              children: [
                // Back button
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 30,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Doctor image
                const _DoctorProfileImage(),

                const SizedBox(height: 18),

                // Doctor details
                _InfoCard(
                  icon: Icons.person,
                  title: 'Name',
                  value: 'Dr. Rahul Sharma',
                ),

                const SizedBox(height: 10),

                _InfoCard(
                  icon: Icons.medical_services,
                  title: 'Specialization',
                  value: 'Cardiologist',
                ),

                const SizedBox(height: 10),

                _InfoCard(
                  icon: Icons.star,
                  title: 'Rating',
                  value: '4.8 / 5',
                ),

                const SizedBox(height: 10),

                _InfoCard(
                  icon: Icons.location_pin,
                  title: 'Location',
                  value: 'Delhi, India',
                ),

                const SizedBox(height: 10),

                _InfoCard(
                  icon: Icons.calendar_month,
                  title: 'Availability',
                  value: 'Mon - Sat',
                ),

                const SizedBox(height: 10),

                _InfoCard(
                  icon: Icons.more_horiz,
                  title: 'About Doctor',
                  value: '10 years experience',
                ),

                const SizedBox(height: 10),

                _InfoCard(
                  icon: Icons.currency_rupee,
                  title: 'Consultation Fee',
                  value: '₹500',
                ),

                const SizedBox(height: 16),

                // Book now button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to appointment booking screen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryTeal,
                      foregroundColor: Colors.black87,
                      elevation: 5,
                      shadowColor: Colors.black54,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Book now',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// --------------------------------------------------
// REUSABLE INFORMATION CARD
// --------------------------------------------------

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 48,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: DoctorProfileScreen.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 23,
            color: _getIconColor(),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),

          // Show value only if you want actual doctor data.
          // You can remove this later if your UI should exactly
          // match the placeholder design.
          if (value.isNotEmpty)
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _getIconColor() {
    if (icon == Icons.star) {
      return Colors.amber;
    }

    if (icon == Icons.location_pin) {
      return Colors.red;
    }

    if (icon == Icons.currency_rupee) {
      return const Color(0xFF9A6B18);
    }

    if (icon == Icons.calendar_month) {
      return const Color(0xFF777777);
    }

    return const Color(0xFF527C93);
  }
}


// --------------------------------------------------
// DOCTOR PROFILE IMAGE PLACEHOLDER
// --------------------------------------------------

class _DoctorProfileImage extends StatelessWidget {
  const _DoctorProfileImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      height: 165,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.75),
      ),
      child: Center(
        child: Container(
          width: 130,
          height: 130,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFD5EFBF),
          ),
          child: const Icon(
            Icons.person,
            size: 90,
            color: Color(0xFF3E5D63),
          ),
        ),
      ),
    );
  }
}