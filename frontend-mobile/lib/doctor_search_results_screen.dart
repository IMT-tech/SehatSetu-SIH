import 'package:flutter/material.dart';
import 'doctor_booking_screen.dart';

// ============================================================
// MOCK DOCTOR MODEL
// ============================================================

class MockDoctor {
  final String name;
  final String specialization;
  final String location;
  final DateTime availableDate;
  final TimeOfDay availableTime;
  final double rating;
  final int experience;
  final int consultationFee;

  const MockDoctor({
    required this.name,
    required this.specialization,
    required this.location,
    required this.availableDate,
    required this.availableTime,
    required this.rating,
    required this.experience,
    required this.consultationFee,
  });
}

// ============================================================
// RESULTS SCREEN
// ============================================================

class DoctorSearchResultsScreen extends StatefulWidget {
  final String specialization;
  final String location;
  final DateTime date;
  final TimeOfDay time;

  const DoctorSearchResultsScreen({
    super.key,
    required this.specialization,
    required this.location,
    required this.date,
    required this.time,
  });

  @override
  State<DoctorSearchResultsScreen> createState() =>
      _DoctorSearchResultsScreenState();
}

class _DoctorSearchResultsScreenState
    extends State<DoctorSearchResultsScreen> {
  final TextEditingController _symptomsController =
      TextEditingController();

  late final List<MockDoctor> _doctors;

  // ============================================================
  // CREATE MOCK DOCTORS
  // ============================================================

  @override
  void initState() {
    super.initState();

    // IMPORTANT:
    // The mock doctors use the exact filters selected
    // by the user.
    //
    // Therefore, regardless of which specialization/location
    // the user selects, the demo will show doctors.

    _doctors = [
      MockDoctor(
        name: 'Dr. Ananya Sharma',
        specialization: widget.specialization,
        location: widget.location,
        availableDate: widget.date,
        availableTime: widget.time,
        rating: 4.8,
        experience: 12,
        consultationFee: 500,
      ),

      MockDoctor(
        name: 'Dr. Rahul Verma',
        specialization: widget.specialization,
        location: widget.location,
        availableDate: widget.date,
        availableTime: widget.time,
        rating: 4.7,
        experience: 9,
        consultationFee: 400,
      ),

      MockDoctor(
        name: 'Dr. Priya Mehta',
        specialization: widget.specialization,
        location: widget.location,
        availableDate: widget.date,
        availableTime: widget.time,
        rating: 4.9,
        experience: 15,
        consultationFee: 600,
      ),

      MockDoctor(
        name: 'Dr. Arjun Singh',
        specialization: widget.specialization,
        location: widget.location,
        availableDate: widget.date,
        availableTime: widget.time,
        rating: 4.6,
        experience: 8,
        consultationFee: 350,
      ),
    ];
  }

  @override
  void dispose() {
    _symptomsController.dispose();
    super.dispose();
  }

  // ============================================================
  // FORMAT DATE
  // ============================================================

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  // ============================================================
  // INFO ROW
  // ============================================================

  Widget _infoRow(
    IconData icon,
    String value,
  ) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: const Color(0xFF14B8A6),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // DOCTOR CARD
  // ============================================================

  Widget _doctorCard(MockDoctor doctor) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          // ==================================================
          // DOCTOR HEADER
          // ==================================================

          Row(
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor:
                    Color(0xFFDDF7EF),
                child: Icon(
                  Icons.person,
                  color:
                      Color(0xFF14B8A6),
                  size: 32,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style:
                          const TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      doctor.specialization,
                      style:
                          const TextStyle(
                        color:
                            Color(0xFF14B8A6),
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 19,
                  ),

                  const SizedBox(width: 3),

                  Text(
                    doctor.rating
                        .toString(),
                    style:
                        const TextStyle(
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ==================================================
          // LOCATION
          // ==================================================

          _infoRow(
            Icons.location_on_outlined,
            doctor.location,
          ),

          const SizedBox(height: 10),

          // ==================================================
          // DATE
          // ==================================================

          _infoRow(
            Icons.calendar_today_outlined,
            'Available: ${_formatDate(doctor.availableDate)}',
          ),

          const SizedBox(height: 10),

          // ==================================================
          // TIME
          // ==================================================

          _infoRow(
            Icons.access_time_outlined,
            'Time: ${doctor.availableTime.format(context)}',
          ),

          const SizedBox(height: 10),

          // ==================================================
          // EXPERIENCE
          // ==================================================

          _infoRow(
            Icons.work_outline,
            '${doctor.experience} years experience',
          ),

          const SizedBox(height: 10),

          // ==================================================
          // FEE
          // ==================================================

          _infoRow(
            Icons.currency_rupee,
            'Consultation fee: ₹${doctor.consultationFee}',
          ),

          const SizedBox(height: 16),

          // ==================================================
          // BOOK BUTTON
          // ==================================================

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                _bookDoctor(doctor);
              },
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF14B8A6),
                foregroundColor:
                    Colors.white,
                elevation: 0,
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),
              ),
              child: const Text(
                'Book Doctor',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // OPEN BOOKING SCREEN
  // ============================================================

  void _bookDoctor(MockDoctor doctor) {
    final String symptoms =
        _symptomsController.text.trim();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            DoctorBookingScreen(
          doctorName: doctor.name,
          specialization:
              doctor.specialization,
          location: doctor.location,
          date: doctor.availableDate,
          time: doctor.availableTime,
          symptoms: symptoms,
        ),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFE8F8F2),

      appBar: AppBar(
        title: const Text(
          'Available Doctors',
          style: TextStyle(
            fontWeight:
                FontWeight.w700,
          ),
        ),
        backgroundColor:
            const Color(0xFF14B8A6),
        foregroundColor:
            Colors.white,
        elevation: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.fromLTRB(
            20,
            20,
            20,
            30,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              // ==================================================
              // HEADER
              // ==================================================

              const Text(
                'Doctors Matching Your Search',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                '${widget.specialization} • '
                '${widget.location}',
                style:
                    const TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                '${_formatDate(widget.date)} • '
                '${widget.time.format(context)}',
                style:
                    const TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 22),

              // ==================================================
              // SYMPTOMS
              // ==================================================

              const Text(
                'Patient Symptoms',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Describe what you are currently experiencing.',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    _symptomsController,
                maxLines: 4,
                decoration:
                    InputDecoration(
                  hintText:
                      'e.g. fever, cough, headache, chest pain...',
                  prefixIcon:
                      const Padding(
                    padding:
                        EdgeInsets.only(
                      bottom: 55,
                    ),
                    child: Icon(
                      Icons
                          .medical_information_outlined,
                      color:
                          Color(0xFF14B8A6),
                    ),
                  ),
                  filled: true,
                  fillColor:
                      Colors.white,
                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                      16,
                    ),
                    borderSide:
                        BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // ==================================================
              // COUNT
              // ==================================================

              Text(
                '${_doctors.length} doctors found',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),

              const SizedBox(height: 12),

              // ==================================================
              // DOCTORS
              // ==================================================

              ..._doctors.map(
                _doctorCard,
              ),
            ],
          ),
        ),
      ),
    );
  }
}