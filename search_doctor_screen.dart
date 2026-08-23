import 'package:flutter/material.dart';
import 'doctor_search_results_screen.dart';

class SearchDoctorScreen extends StatefulWidget {
  const SearchDoctorScreen({super.key});

  @override
  State<SearchDoctorScreen> createState() => _SearchDoctorScreenState();
}

class _SearchDoctorScreenState extends State<SearchDoctorScreen> {
  String? _selectedSpecialization;
  String? _selectedLocation;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  final TextEditingController _locationController =
      TextEditingController();

  // ============================================================
  // SPECIALIZATIONS
  // ============================================================

  final List<String> _specializations = [
    'General Physician',
    'Internal Medicine',
    'Cardiologist',
    'Cardiac Surgeon',
    'Pediatrician',
    'Neonatologist',
    'Dermatologist',
    'Gynecologist',
    'Obstetrician',
    'Orthopedic Surgeon',
    'Neurologist',
    'Neurosurgeon',
    'Psychiatrist',
    'Psychologist',
    'Ophthalmologist',
    'ENT Specialist',
    'Dentist',
    'Oral and Maxillofacial Surgeon',
    'Urologist',
    'Nephrologist',
    'Gastroenterologist',
    'Hepatologist',
    'Pulmonologist',
    'Endocrinologist',
    'Rheumatologist',
    'Oncologist',
    'Radiation Oncologist',
    'Medical Oncologist',
    'Surgical Oncologist',
    'Hematologist',
    'Immunologist',
    'Allergist',
    'Infectious Disease Specialist',
    'Diabetologist',
    'Geriatrician',
    'Pulmonary Medicine Specialist',
    'Critical Care Specialist',
    'Emergency Medicine Specialist',
    'Anesthesiologist',
    'Pathologist',
    'Radiologist',
    'Nuclear Medicine Specialist',
    'Plastic Surgeon',
    'Vascular Surgeon',
    'Thoracic Surgeon',
    'Colorectal Surgeon',
    'Bariatric Surgeon',
    'Spine Surgeon',
    'Sports Medicine Specialist',
    'Pain Management Specialist',
    'Physiotherapist',
    'Dietitian',
    'Nutritionist',
    'Ayurvedic Doctor',
    'Homeopathic Doctor',
    'Sexologist',
    'Pediatric Surgeon',
    'Reproductive Medicine Specialist',
    'Infertility Specialist',
    'Maternal-Fetal Medicine Specialist',
  ];

  // ============================================================
  // LOCAL LOCATION DATA
  //
  // No Google API.
  // User can ALSO type any location manually.
  // ============================================================

  final List<String> _locations = [
    'Bachhrawan, Raebareli, Uttar Pradesh, India',
    'Bachhrawan Railway Station, Raebareli, Uttar Pradesh, India',
    'Bachhrawan, Maharajganj, Raebareli, Uttar Pradesh, 229301, India',
    'Raebareli, Uttar Pradesh, India',
    'Lucknow, Uttar Pradesh, India',
    'Kanpur, Uttar Pradesh, India',
    'Unnao, Uttar Pradesh, India',
    'Nabha Civil Hospital',
    'Patiala District Hub',
    'Sub-Center 04',
    'Community Health Center',
    'District Hospital Raebareli',
    'AIIMS Lucknow',
    'KGMU Lucknow',
  ];

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  // ============================================================
  // DATE PICKER
  // ============================================================

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // ============================================================
  // TIME PICKER
  // ============================================================

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  // ============================================================
  // SPECIALIZATION SEARCH
  // ============================================================

  Future<void> _showSpecializationPicker() async {
    final TextEditingController searchController =
        TextEditingController();

    List<String> filteredSpecializations = List.from(_specializations);

    final String? result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  Container(
                    width: 45,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'Select Specialization',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: TextField(
                      controller: searchController,
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: 'Search specialization...',
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Color(0xFF14B8A6),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF3F6F5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) {
                        setModalState(() {
                          filteredSpecializations =
                              _specializations
                                  .where(
                                    (specialization) =>
                                        specialization
                                            .toLowerCase()
                                            .contains(
                                              value.toLowerCase(),
                                            ),
                                  )
                                  .toList();
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(
                    child: filteredSpecializations.isEmpty
                        ? const Center(
                            child: Text(
                              'No specialization found',
                              style: TextStyle(
                                color: Colors.black54,
                              ),
                            ),
                          )
                        : ListView.separated(
                            itemCount:
                                filteredSpecializations.length,
                            separatorBuilder: (_, __) =>
                                const Divider(
                              height: 1,
                            ),
                            itemBuilder: (context, index) {
                              final specialization =
                                  filteredSpecializations[index];

                              return ListTile(
                                leading: const Icon(
                                  Icons.medical_services_outlined,
                                  color: Color(0xFF14B8A6),
                                ),
                                title: Text(
                                  specialization,
                                  style: const TextStyle(
                                    fontSize: 15,
                                  ),
                                ),
                                trailing:
                                    specialization ==
                                            _selectedSpecialization
                                        ? const Icon(
                                            Icons.check,
                                            color:
                                                Color(0xFF14B8A6),
                                          )
                                        : null,
                                onTap: () {
                                  Navigator.pop(
                                    context,
                                    specialization,
                                  );
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    searchController.dispose();

    if (result != null) {
      setState(() {
        _selectedSpecialization = result;
      });
    }
  }

  // ============================================================
  // LOCATION SEARCH
  // ============================================================

  Future<void> _showLocationSearch() async {
    final TextEditingController searchController =
        TextEditingController(
      text: _selectedLocation ?? '',
    );

    List<String> filteredLocations = List.from(_locations);

    final String? result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.75,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  Container(
                    width: 45,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'Search Location',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: TextField(
                      controller: searchController,
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText:
                            'Search city, area, hospital...',
                        prefixIcon: const Icon(
                          Icons.location_on_outlined,
                          color: Color(0xFF14B8A6),
                        ),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            searchController.clear();

                            setModalState(() {
                              filteredLocations =
                                  List.from(_locations);
                            });
                          },
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF3F6F5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) {
                        setModalState(() {
                          filteredLocations = _locations
                              .where(
                                (location) =>
                                    location
                                        .toLowerCase()
                                        .contains(
                                          value.toLowerCase(),
                                        ),
                              )
                              .toList();
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(
                    child: filteredLocations.isEmpty
                        ? const Center(
                            child: Text(
                              'No saved location found.\n'
                              'You can use the typed location.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black54,
                              ),
                            ),
                          )
                        : ListView.separated(
                            itemCount:
                                filteredLocations.length,
                            separatorBuilder: (_, __) =>
                                const Divider(
                              height: 1,
                            ),
                            itemBuilder: (context, index) {
                              final location =
                                  filteredLocations[index];

                              return ListTile(
                                leading: const Icon(
                                  Icons.location_on_outlined,
                                  color: Color(0xFF14B8A6),
                                ),
                                title: Text(
                                  location,
                                  style: const TextStyle(
                                    fontSize: 15,
                                  ),
                                ),
                                onTap: () {
                                  Navigator.pop(
                                    context,
                                    location,
                                  );
                                },
                              );
                            },
                          ),
                  ),

                  // Use whatever the user typed.
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            final typedLocation =
                                searchController.text.trim();

                            if (typedLocation.isNotEmpty) {
                              Navigator.pop(
                                context,
                                typedLocation,
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF14B8A6),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Use This Location',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    searchController.dispose();

    if (result != null && result.trim().isNotEmpty) {
      setState(() {
        _selectedLocation = result.trim();
        _locationController.text = result.trim();
      });
    }
  }

  // ============================================================
  // FORM VALIDATION + SEARCH
  // ============================================================

  void _searchDoctor() {
    if (_selectedSpecialization == null) {
      _showError('Please select a specialization.');
      return;
    }

    if (_selectedLocation == null ||
        _selectedLocation!.trim().isEmpty) {
      _showError('Please select or enter a location.');
      return;
    }

    if (_selectedDate == null) {
      _showError('Please select an availability date.');
      return;
    }

    if (_selectedTime == null) {
      _showError('Please select an availability time.');
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DoctorSearchResultsScreen(
          specialization: _selectedSpecialization!,
          location: _selectedLocation!,
          date: _selectedDate!,
          time: _selectedTime!,
        ),
      ),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ============================================================
  // UI HELPERS
  // ============================================================

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(
        icon,
        color: const Color(0xFF14B8A6),
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F8F2),
      appBar: AppBar(
        title: const Text(
          'Search Doctor',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: const Color(0xFF14B8A6),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            20,
            24,
            20,
            32,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                'Find an Available Doctor',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Select specialization, location, date '
                'and time to find a doctor.',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 26),

              // ==================================================
              // SPECIALIZATION
              // ==================================================

              const Text(
                'Specialization *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 7),

              InkWell(
                onTap: _showSpecializationPicker,
                borderRadius: BorderRadius.circular(14),
                child: InputDecorator(
                  decoration: _inputDecoration(
                    hintText: 'Select specialization',
                    icon:
                        Icons.medical_services_outlined,
                    suffixIcon: const Icon(
                      Icons.keyboard_arrow_down,
                    ),
                  ),
                  child: Text(
                    _selectedSpecialization ??
                        'Select specialization',
                    style: TextStyle(
                      fontSize: 15,
                      color:
                          _selectedSpecialization == null
                              ? Colors.black45
                              : Colors.black87,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // LOCATION
              // ==================================================

              const Text(
                'Location *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 7),

              InkWell(
                onTap: _showLocationSearch,
                borderRadius: BorderRadius.circular(14),
                child: InputDecorator(
                  decoration: _inputDecoration(
                    hintText:
                        'Search city, area or hospital',
                    icon: Icons.location_on_outlined,
                    suffixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFF14B8A6),
                    ),
                  ),
                  child: Text(
                    _selectedLocation ??
                        'Search location...',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      color: _selectedLocation == null
                          ? Colors.black45
                          : Colors.black87,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // DATE
              // ==================================================

              const Text(
                'Availability Date *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 7),

              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(14),
                child: InputDecorator(
                  decoration: _inputDecoration(
                    hintText:
                        'Select availability date',
                    icon: Icons.calendar_today_outlined,
                  ),
                  child: Text(
                    _selectedDate == null
                        ? 'Select availability date'
                        : _formatDate(_selectedDate!),
                    style: TextStyle(
                      fontSize: 15,
                      color: _selectedDate == null
                          ? Colors.black45
                          : Colors.black87,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ==================================================
              // TIME
              // ==================================================

              const Text(
                'Availability Time *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 7),

              InkWell(
                onTap: _pickTime,
                borderRadius: BorderRadius.circular(14),
                child: InputDecorator(
                  decoration: _inputDecoration(
                    hintText:
                        'Select availability time',
                    icon: Icons.access_time_outlined,
                  ),
                  child: Text(
                    _selectedTime == null
                        ? 'Select availability time'
                        : _selectedTime!.format(context),
                    style: TextStyle(
                      fontSize: 15,
                      color: _selectedTime == null
                          ? Colors.black45
                          : Colors.black87,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // ==================================================
              // SEARCH BUTTON
              // ==================================================

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: _searchDoctor,
                  icon: const Icon(Icons.search),
                  label: const Text(
                    'Search Doctor',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF14B8A6),
                    foregroundColor: Colors.white,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              const Center(
                child: Text(
                  '* Required fields',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}