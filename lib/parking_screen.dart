import 'package:flutter/material.dart';

// =========================================================
// THEME COLORS
// Same theme as ForgotPasswordScreen
// =========================================================

const Color kPrimary = Color(0xFF1D4E5F);
const Color kAccent = Color(0xFFC9963B);
const Color kGreyText = Color(0xFF6B7280);

// =========================================================
// PARKING SCREEN
// =========================================================

class ParkingScreen extends StatefulWidget {
  const ParkingScreen({super.key});

  @override
  State<ParkingScreen> createState() => _ParkingScreenState();
}

class _ParkingScreenState extends State<ParkingScreen> {
  final _formKey = GlobalKey<FormState>();

  // =========================================================
  // CONTROLLERS
  // =========================================================

  final TextEditingController vehicleNumberController =
      TextEditingController();

  final TextEditingController customVehicleController =
      TextEditingController();

  final TextEditingController durationController =
      TextEditingController();

  // =========================================================
  // VARIABLES
  // =========================================================

  String selectedVehicleType = 'Car';

  String selectedDurationUnit = 'Days';

  DateTime? selectedDate;

  TimeOfDay? selectedTime;

  bool showCustomVehicleField = false;

  // =========================================================
  // VEHICLE TYPES
  // =========================================================

  final List<String> vehicleTypes = [
    'Car',
    'SUV',
    'Van',
    'Bike',
    'Truck',
    'Other',
  ];

  // =========================================================
  // DURATION UNITS
  // =========================================================

  final List<String> durationUnits = [
    'Days',
    'Weeks',
    'Months',
  ];

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    vehicleNumberController.dispose();
    customVehicleController.dispose();
    durationController.dispose();
    super.dispose();
  }

  // =========================================================
  // SELECT DATE
  // =========================================================

  Future<void> selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(days: 365),
      ),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: kPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  // =========================================================
  // SELECT TIME
  // =========================================================

  Future<void> selectTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: kPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }

  // =========================================================
  // FORMAT DATE
  // =========================================================

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // =========================================================
  // SHOW MESSAGE
  // =========================================================

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // =========================================================
  // CONTINUE BOOKING
  // =========================================================

  void continueBooking() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedDate == null) {
      showMessage('Please select your parking date');
      return;
    }

    if (selectedTime == null) {
      showMessage('Please select your arrival time');
      return;
    }

    if (selectedVehicleType == 'Other' &&
        customVehicleController.text.trim().isEmpty) {
      showMessage('Please enter your vehicle type');
      return;
    }

    showMessage(
      'Parking details are ready for confirmation',
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isWide = screenWidth > 700;

    final double horizontalPadding =
        isWide ? screenWidth * 0.15 : 20;

    return Scaffold(
      backgroundColor: Colors.white,

      // =====================================================
      // APP BAR
      // =====================================================

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: kPrimary,
            size: 20,
          ),
        ),

        title: const Text(
          'Car Parking',
          style: TextStyle(
            color: kPrimary,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),

      // =====================================================
      // BODY
      // =====================================================

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            12,
            horizontalPadding,
            30,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // =================================================
                // HEADER CARD
                // =================================================

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF1F2),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    children: [

                      Container(
                        width: 58,
                        height: 58,

                        decoration: BoxDecoration(
                          color: kPrimary,
                          borderRadius:
                              BorderRadius.circular(16),
                        ),

                        child: const Icon(
                          Icons.local_parking,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 14),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(
                              'Safe & Secure Parking',
                              style: TextStyle(
                                color: kPrimary,
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              'Reserve a parking space for your vehicle at Butt Car Stand.',
                              style: TextStyle(
                                color: kGreyText,
                                fontSize: 12.5,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 26),

                // =================================================
                // PARKING LOCATION
                // =================================================

                const SectionTitle(
                  title: 'Parking Location',
                ),

                const SizedBox(height: 10),

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFA),
                    borderRadius: BorderRadius.circular(14),

                    border: Border.all(
                      color: const Color(0xFFE5E7EB),
                    ),
                  ),

                  child: const Row(
                    children: [

                      Icon(
                        Icons.location_on_outlined,
                        color: kAccent,
                      ),

                      SizedBox(width: 10),

                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(
                            'Butt Car Stand',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),

                          SizedBox(height: 3),

                          Text(
                            'Karianwala',
                            style: TextStyle(
                              color: kGreyText,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 26),

                // =================================================
                // VEHICLE INFORMATION
                // =================================================

                const SectionTitle(
                  title: 'Vehicle Information',
                ),

                const SizedBox(height: 10),

                const Text(
                  'Select Vehicle Type',
                  style: TextStyle(
                    color: kGreyText,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 10),

                // VEHICLE TYPE OPTIONS

                Wrap(
                  spacing: 8,
                  runSpacing: 8,

                  children: vehicleTypes.map((type) {

                    final bool isSelected =
                        selectedVehicleType == type;

                    return ChoiceChip(
                      label: Text(type),

                      selected: isSelected,

                      onSelected: (_) {
                        setState(() {

                          selectedVehicleType = type;

                          showCustomVehicleField =
                              type == 'Other';

                          if (type != 'Other') {
                            customVehicleController.clear();
                          }
                        });
                      },

                      selectedColor: kPrimary,

                      backgroundColor:
                          const Color(0xFFF3F4F6),

                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF374151),

                        fontWeight: FontWeight.w600,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(22),

                        side: BorderSide.none,
                      ),
                    );
                  }).toList(),
                ),

                // =================================================
                // CUSTOM VEHICLE TYPE
                // =================================================

                if (showCustomVehicleField) ...[

                  const SizedBox(height: 14),

                  TextFormField(
                    controller: customVehicleController,

                    textCapitalization:
                        TextCapitalization.words,

                    decoration: inputDecoration(
                      hint:
                          'e.g. Tractor, Loader, Mini Truck',

                      icon: Icons.edit_outlined,
                    ),

                    validator: (value) {

                      if (selectedVehicleType == 'Other' &&
                          (value == null ||
                              value.trim().isEmpty)) {
                        return 'Please enter vehicle type';
                      }

                      return null;
                    },
                  ),
                ],

                const SizedBox(height: 16),

                // =================================================
                // VEHICLE NUMBER
                // =================================================

                TextFormField(
                  controller: vehicleNumberController,

                  textCapitalization:
                      TextCapitalization.characters,

                  decoration: inputDecoration(
                    hint: 'Vehicle number e.g. ABC-123',

                    icon:
                        Icons.directions_car_outlined,
                  ),

                  validator: (value) {

                    if (value == null ||
                        value.trim().isEmpty) {
                      return 'Please enter vehicle number';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 26),

                // =================================================
                // PARKING DETAILS
                // =================================================

                const SectionTitle(
                  title: 'Parking Details',
                ),

                const SizedBox(height: 10),

                LayoutBuilder(
                  builder: (context, constraints) {

                    final bool isSmallScreen =
                        constraints.maxWidth < 500;

                    if (isSmallScreen) {

                      return Column(
                        children: [

                          DateTimeCard(
                            icon:
                                Icons.calendar_month_outlined,

                            title: 'Parking Date',

                            value: selectedDate == null
                                ? 'Select Date'
                                : formatDate(selectedDate!),

                            onTap: selectDate,
                          ),

                          const SizedBox(height: 12),

                          DateTimeCard(
                            icon:
                                Icons.access_time_outlined,

                            title: 'Arrival Time',

                            value: selectedTime == null
                                ? 'Select Time'
                                : selectedTime!.format(
                                    context,
                                  ),

                            onTap: selectTime,
                          ),
                        ],
                      );
                    }

                    return Row(
                      children: [

                        Expanded(
                          child: DateTimeCard(
                            icon:
                                Icons.calendar_month_outlined,

                            title: 'Parking Date',

                            value: selectedDate == null
                                ? 'Select Date'
                                : formatDate(selectedDate!),

                            onTap: selectDate,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: DateTimeCard(
                            icon:
                                Icons.access_time_outlined,

                            title: 'Arrival Time',

                            value: selectedTime == null
                                ? 'Select Time'
                                : selectedTime!.format(
                                    context,
                                  ),

                            onTap: selectTime,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 26),

                // =================================================
                // PARKING DURATION
                // =================================================

                const SectionTitle(
                  title: 'Parking Duration',
                ),

                const SizedBox(height: 8),

                const Text(
                  'Enter how long you need parking for.',
                  style: TextStyle(
                    color: kGreyText,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    // NUMBER

                    Expanded(
                      flex: 2,

                      child: TextFormField(
                        controller: durationController,

                        keyboardType:
                            TextInputType.number,

                        decoration: inputDecoration(
                          hint: 'e.g. 1',

                          icon:
                              Icons.timer_outlined,
                        ),

                        validator: (value) {

                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Required';
                          }

                          final int? number =
                              int.tryParse(
                            value.trim(),
                          );

                          if (number == null ||
                              number <= 0) {
                            return 'Invalid';
                          }

                          return null;
                        },
                      ),
                    ),

                    const SizedBox(width: 12),

                    // UNIT

                    Expanded(
                      flex: 2,

                      child: DropdownButtonFormField<
                          String>(
                        initialValue:
                            selectedDurationUnit,

                        decoration: InputDecoration(
                          filled: true,

                          fillColor:
                              const Color(0xFFF3F4F6),

                          contentPadding:
                              const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 16,
                          ),

                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(
                              14,
                            ),

                            borderSide:
                                BorderSide.none,
                          ),

                          enabledBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(
                              14,
                            ),

                            borderSide:
                                BorderSide.none,
                          ),

                          focusedBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(
                              14,
                            ),

                            borderSide:
                                const BorderSide(
                              color: kPrimary,
                              width: 1.6,
                            ),
                          ),
                        ),

                        items: durationUnits.map(
                          (unit) {

                            return DropdownMenuItem(
                              value: unit,

                              child: Text(unit),
                            );
                          },
                        ).toList(),

                        onChanged: (value) {

                          if (value != null) {

                            setState(() {

                              selectedDurationUnit =
                                  value;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // DURATION EXAMPLES

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(13),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFA),

                    borderRadius:
                        BorderRadius.circular(12),
                  ),

                  child: const Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Icon(
                        Icons.lightbulb_outline,
                        color: kAccent,
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          'Examples: 3 Days, 2 Weeks, 1 Month, or 3 Months.',
                          style: TextStyle(
                            color: kGreyText,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 26),

                // =================================================
                // PARKING GUIDELINES
                // =================================================

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFA),

                    borderRadius:
                        BorderRadius.circular(16),

                    border: Border.all(
                      color: const Color(0xFFE5E7EB),
                    ),
                  ),

                  child: const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Row(
                        children: [

                          Icon(
                            Icons.info_outline,
                            color: kPrimary,
                            size: 20,
                          ),

                          SizedBox(width: 8),

                          Text(
                            'Parking Guidelines',
                            style: TextStyle(
                              color: kPrimary,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 12),

                      GuidelineItem(
                        text:
                            'Please provide accurate vehicle information.',
                      ),

                      GuidelineItem(
                        text:
                            'Parking availability is subject to confirmation.',
                      ),

                      GuidelineItem(
                        text:
                            'Please select the expected parking duration accurately.',
                      ),

                      GuidelineItem(
                        text:
                            'For long-term parking arrangements, contact Butt Car Stand.',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // =================================================
                // CONTINUE BUTTON
                // =================================================

                SizedBox(
                  width: double.infinity,

                  height: 54,

                  child: ElevatedButton(
                    onPressed: continueBooking,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimary,

                      foregroundColor: Colors.white,

                      elevation: 0,

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(14),
                      ),
                    ),

                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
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

// =========================================================
// SECTION TITLE
// =========================================================

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Text(
      title,

      style: const TextStyle(
        fontSize: 16,

        fontWeight: FontWeight.w800,

        color: Color(0xFF1F2937),
      ),
    );
  }
}

// =========================================================
// INPUT DECORATION
// =========================================================

InputDecoration inputDecoration({
  required String hint,
  required IconData icon,
}) {

  return InputDecoration(
    hintText: hint,

    hintStyle: const TextStyle(
      color: kGreyText,
      fontSize: 13,
    ),

    prefixIcon: Icon(
      icon,

      color: kPrimary,

      size: 20,
    ),

    filled: true,

    fillColor: const Color(0xFFF3F4F6),

    contentPadding:
        const EdgeInsets.symmetric(
      vertical: 16,

      horizontal: 4,
    ),

    border: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(14),

      borderSide: BorderSide.none,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(14),

      borderSide: BorderSide.none,
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(14),

      borderSide: const BorderSide(
        color: kPrimary,

        width: 1.6,
      ),
    ),

    errorBorder: OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(14),

      borderSide: const BorderSide(
        color: Colors.redAccent,

        width: 1.2,
      ),
    ),

    focusedErrorBorder:
        OutlineInputBorder(
      borderRadius:
          BorderRadius.circular(14),

      borderSide: const BorderSide(
        color: Colors.redAccent,

        width: 1.2,
      ),
    ),
  );
}

// =========================================================
// DATE TIME CARD
// =========================================================

class DateTimeCard extends StatelessWidget {

  final IconData icon;

  final String title;

  final String value;

  final VoidCallback onTap;

  const DateTimeCard({
    super.key,

    required this.icon,

    required this.title,

    required this.value,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: double.infinity,

        padding:
            const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color:
              const Color(0xFFF3F4F6),

          borderRadius:
              BorderRadius.circular(14),
        ),

        child: Row(
          children: [

            Icon(
              icon,

              color: kPrimary,

              size: 22,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    title,

                    style: const TextStyle(
                      color: kGreyText,

                      fontSize: 11,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    value,

                    style: const TextStyle(
                      color:
                          Color(0xFF1F2937),

                      fontSize: 13,

                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================
// GUIDELINE ITEM
// =========================================================

class GuidelineItem extends StatelessWidget {

  final String text;

  const GuidelineItem({
    super.key,

    required this.text,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 8,
      ),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          const Text(
            '•',

            style: TextStyle(
              color: kAccent,

              fontSize: 18,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              text,

              style: const TextStyle(
                color: kGreyText,

                fontSize: 12,

                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}