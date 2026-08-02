import 'package:flutter/material.dart';

const Color kPrimary = Color(0xFF1D4E5F);
const Color kAccent = Color(0xFFC9963B);
const Color kGreyText = Color(0xFF6B7280);
const Color kBg = Colors.white;

// ---------- Event type ----------
const List<String> eventTypes = [
  'Wedding',
  'Engagement',
  'Birthday',
  'Other',
];

// ---------- Decoration style ----------
class DecorStyle {
  final String name;
  final String description;
  final IconData icon;

  const DecorStyle({
    required this.name,
    required this.description,
    required this.icon,
  });
}

const List<DecorStyle> decorStyles = [
  DecorStyle(
    name: 'Floral',
    description: 'Fresh flower garlands & bouquet on bonnet',
    icon: Icons.local_florist,
  ),
  DecorStyle(
    name: 'Ribbon & Balloons',
    description: 'Ribbons, bows and balloon arrangements',
    icon: Icons.celebration,
  ),
  DecorStyle(
    name: 'LED Lights',
    description: 'Elegant LED lighting for evening events',
    icon: Icons.light_mode,
  ),
  DecorStyle(
    name: 'Simple',
    description: 'Clean look with just a ribbon on bonnet',
    icon: Icons.circle_outlined,
  ),
];

// ---------- Event car (full catalog, with daily rent shown) ----------
class EventCar {
  final String name;
  final String type;
  final IconData icon;
  final double pricePerDay;
  final int seats;
  final bool available;

  const EventCar({
    required this.name,
    required this.type,
    required this.icon,
    required this.pricePerDay,
    required this.seats,
    required this.available,
  });
}

const List<EventCar> eventCars = [
  EventCar(
    name: 'Suzuki Alto',
    type: 'Hatchback',
    icon: Icons.directions_car_filled,
    pricePerDay: 5000,
    seats: 4,
    available: true,
  ),
  EventCar(
    name: 'Toyota Corolla',
    type: 'Sedan',
    icon: Icons.directions_car,
    pricePerDay: 8000,
    seats: 5,
    available: true,
  ),
  EventCar(
    name: 'Honda Civic',
    type: 'Sedan',
    icon: Icons.directions_car,
    pricePerDay: 9500,
    seats: 5,
    available: true,
  ),
  EventCar(
    name: 'KIA Sportage',
    type: 'SUV',
    icon: Icons.airport_shuttle,
    pricePerDay: 15000,
    seats: 5,
    available: true,
  ),
  EventCar(
    name: 'Toyota Hiace',
    type: 'Van',
    icon: Icons.airport_shuttle,
    pricePerDay: 20000,
    seats: 12,
    available: true,
  ),
  EventCar(
    name: 'Suzuki Bolan',
    type: 'Van',
    icon: Icons.local_shipping,
    pricePerDay: 7000,
    seats: 8,
    available: true,
  ),
];

// ---------- Wedding / Event Car Screen ----------
class WeddingEventCarScreen extends StatefulWidget {
  const WeddingEventCarScreen({super.key});

  @override
  State<WeddingEventCarScreen> createState() => _WeddingEventCarScreenState();
}

class _WeddingEventCarScreenState extends State<WeddingEventCarScreen> {
  String selectedEventType = 'Wedding';
  EventCar? selectedCar;
  DecorStyle? selectedDecor;
  final TextEditingController dateController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  @override
  void dispose() {
    dateController.dispose();
    phoneController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        dateController.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  void _submitInquiry() {
    if (selectedCar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a car')),
      );
      return;
    }
    if (selectedDecor == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a decoration style')),
      );
      return;
    }
    if (dateController.text.isEmpty || phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in date and phone number')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Inquiry sent! Our team will contact you shortly with the price.',
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isWide = size.width > 700;
    final double hPad = isWide ? size.width * 0.08 : 20;

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ---------- Header ----------
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(hPad, 12, hPad, 28),
                decoration: const BoxDecoration(
                  color: Color(0xFFEAF1F2),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.arrow_back, color: kPrimary),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Wedding / Event Car',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: kPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Decorated car for your special day',
                      style: TextStyle(fontSize: 13.5, color: kGreyText),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.fromLTRB(hPad, 20, hPad, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Notice: price later
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: kAccent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: kAccent.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline,
                              color: kAccent, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Price depends on car, decoration & event duration. Our team will confirm it after reviewing your request.',
                              style: TextStyle(
                                fontSize: 12,
                                color: kPrimary.withValues(alpha: 0.85),
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ---------- Event type ----------
                    const Text(
                      'Event Type',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: eventTypes.map((type) {
                        final isSelected = type == selectedEventType;
                        return ChoiceChip(
                          label: Text(type),
                          selected: isSelected,
                          onSelected: (_) {
                            setState(() {
                              selectedEventType = type;
                            });
                          },
                          selectedColor: kPrimary,
                          backgroundColor: const Color(0xFFF3F4F6),
                          labelStyle: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF374151),
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide.none,
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),

                    // ---------- Car selection ----------
                    const Text(
                      'Select a Car',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),

                    ...eventCars.map((car) {
                      final isSelected = selectedCar?.name == car.name;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedCar = car;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? kPrimary.withValues(alpha: 0.08)
                                  : const Color(0xFFFAFAFA),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSelected
                                    ? kPrimary
                                    : const Color(0xFFE5E7EB),
                                width: isSelected ? 1.5 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(car.icon, color: kPrimary, size: 24),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        car.name,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${car.seats} Seats',
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: kGreyText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  isSelected
                                      ? Icons.check_circle
                                      : Icons.radio_button_unchecked,
                                  color: isSelected ? kPrimary : kGreyText,
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 16),

                    // ---------- Decoration style ----------
                    const Text(
                      'Decoration Style',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: decorStyles.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.15,
                      ),
                      itemBuilder: (context, index) {
                        final style = decorStyles[index];
                        final isSelected = selectedDecor?.name == style.name;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedDecor = style;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? kPrimary.withValues(alpha: 0.08)
                                  : const Color(0xFFFAFAFA),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSelected
                                    ? kPrimary
                                    : const Color(0xFFE5E7EB),
                                width: isSelected ? 1.5 : 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Icon(style.icon,
                                        color: kAccent, size: 22),
                                    Icon(
                                      isSelected
                                          ? Icons.check_circle
                                          : Icons.radio_button_unchecked,
                                      color:
                                          isSelected ? kPrimary : kGreyText,
                                      size: 18,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  style.name,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  style.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    color: kGreyText,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Event Details',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),

                    _InquiryTextField(
                      controller: dateController,
                      label: 'Event Date',
                      icon: Icons.calendar_today_outlined,
                      readOnly: true,
                      onTap: _pickDate,
                    ),
                    const SizedBox(height: 12),
                    _InquiryTextField(
                      controller: phoneController,
                      label: 'Phone Number',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    _InquiryTextField(
                      controller: notesController,
                      label: 'Additional Notes (optional)',
                      icon: Icons.edit_note,
                      maxLines: 3,
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submitInquiry,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Send Inquiry',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------- Reusable text field ----------
class _InquiryTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final int maxLines;

  const _InquiryTextField({
    required this.controller,
    required this.label,
    required this.icon,
    this.readOnly = false,
    this.onTap,
    this.keyboardType,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: kGreyText, fontSize: 13),
        prefixIcon: Icon(icon, color: kAccent, size: 20),
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: kPrimary, width: 1.5),
        ),
      ),
    );
  }
}