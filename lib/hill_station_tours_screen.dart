import 'package:flutter/material.dart';

const Color kPrimary = Color(0xFF1D4E5F);
const Color kAccent = Color(0xFFC9963B);
const Color kGreyText = Color(0xFF6B7280);
const Color kBg = Colors.white;

// ---------- Destination model ----------
class Destination {
  final String name;
  final String description;
  final IconData icon;

  const Destination({
    required this.name,
    required this.description,
    required this.icon,
  });
}

const List<Destination> destinations = [
  Destination(
    name: 'Murree',
    description: 'Hill station getaway, close to Islamabad',
    icon: Icons.terrain,
  ),
  Destination(
    name: 'Naran',
    description: 'Scenic valley with lakes & mountains',
    icon: Icons.landscape,
  ),
  Destination(
    name: 'Swat',
    description: 'Switzerland of Pakistan',
    icon: Icons.filter_hdr,
  ),
  Destination(
    name: 'Kaghan',
    description: 'Lush green valley, waterfalls & rivers',
    icon: Icons.water,
  ),
  Destination(
    name: 'Nathia Gali',
    description: 'Cool pine forests & hiking trails',
    icon: Icons.forest,
  ),
  Destination(
    name: 'Hunza',
    description: 'Breathtaking peaks & ancient forts',
    icon: Icons.terrain,
  ),
];

// ---------- Car for tour (reused list, simplified) ----------
class TourCar {
  final String name;
  final IconData icon;
  final int seats;

  const TourCar({
    required this.name,
    required this.icon,
    required this.seats,
  });
}

const List<TourCar> tourCars = [
  TourCar(name: 'Toyota Corolla', icon: Icons.directions_car, seats: 5),
  TourCar(name: 'Honda Civic', icon: Icons.directions_car, seats: 5),
  TourCar(name: 'KIA Sportage', icon: Icons.airport_shuttle, seats: 5),
  TourCar(name: 'Toyota Hiace', icon: Icons.airport_shuttle, seats: 12),
  TourCar(name: 'Suzuki Bolan', icon: Icons.local_shipping, seats: 8),
];

// ---------- Hill Station Tours Screen (destination list) ----------
class HillStationToursScreen extends StatelessWidget {
  const HillStationToursScreen({super.key});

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
                      'Hill Station Tours',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: kPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Trips to Murree, Naran, Swat & more',
                      style: TextStyle(fontSize: 13.5, color: kGreyText),
                    ),
                  ],
                ),
              ),

              // ---------- Destinations ----------
              Padding(
                padding: EdgeInsets.fromLTRB(hPad, 20, hPad, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Choose a Destination',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Select your trip, pick a car, and send us your details.\nOur team will confirm the price for you.',
                      style: TextStyle(fontSize: 12.5, color: kGreyText, height: 1.4),
                    ),
                    const SizedBox(height: 14),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: destinations.length,
                      itemBuilder: (context, index) {
                        final dest = destinations[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: DestinationCard(
                            destination: dest,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      TourInquiryScreen(destination: dest),
                                ),
                              );
                            },
                          ),
                        );
                      },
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

// ---------- Destination card ----------
class DestinationCard extends StatelessWidget {
  final Destination destination;
  final VoidCallback onTap;

  const DestinationCard({
    super.key,
    required this.destination,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: kPrimary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(destination.icon, color: kPrimary, size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    destination.description,
                    style: const TextStyle(fontSize: 11.5, color: kGreyText),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: kGreyText),
          ],
        ),
      ),
    );
  }
}

// ---------- Tour Inquiry Screen (car + details, no fixed price) ----------
class TourInquiryScreen extends StatefulWidget {
  final Destination destination;

  const TourInquiryScreen({super.key, required this.destination});

  @override
  State<TourInquiryScreen> createState() => _TourInquiryScreenState();
}

class _TourInquiryScreenState extends State<TourInquiryScreen> {
  int peopleCount = 1;
  TourCar? selectedCar;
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
        dateController.text =
            '${picked.day}/${picked.month}/${picked.year}';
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
    if (peopleCount > selectedCar!.seats) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${selectedCar!.name} only fits ${selectedCar!.seats} people. Please choose a bigger car.',
          ),
        ),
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
                padding: EdgeInsets.fromLTRB(hPad, 12, hPad, 24),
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
                    Text(
                      widget.destination.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: kPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.destination.description,
                      style: const TextStyle(fontSize: 13.5, color: kGreyText),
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
                              'Price depends on destination & car. Our team will confirm it after reviewing your request.',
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

                    // ---------- People counter ----------
                    const Text(
                      'How Many People?',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFAFAFA),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.people_outline,
                                  color: kAccent, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Travelers',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              _CounterButton(
                                icon: Icons.remove,
                                onTap: () {
                                  if (peopleCount > 1) {
                                    setState(() {
                                      peopleCount--;
                                      if (selectedCar != null &&
                                          selectedCar!.seats < peopleCount) {
                                        selectedCar = null;
                                      }
                                    });
                                  }
                                },
                              ),
                              SizedBox(
                                width: 36,
                                child: Text(
                                  '$peopleCount',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: kPrimary,
                                  ),
                                ),
                              ),
                              _CounterButton(
                                icon: Icons.add,
                                onTap: () {
                                  setState(() {
                                    peopleCount++;
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ---------- Car selection (filtered by people count) ----------
                    const Text(
                      'Select a Car',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Cars that fit $peopleCount ${peopleCount == 1 ? 'person' : 'people'} are marked as recommended',
                      style: const TextStyle(fontSize: 11.5, color: kGreyText),
                    ),
                    const SizedBox(height: 10),

                    ...tourCars.map((car) {
                      final isSelected = selectedCar?.name == car.name;
                      final fitsGroup = car.seats >= peopleCount;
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
                                      Row(
                                        children: [
                                          Text(
                                            car.name,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          if (fitsGroup) ...[
                                            const SizedBox(width: 6),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 6,
                                                vertical: 1,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.green
                                                    .withValues(alpha: 0.12),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                'Recommended',
                                                style: TextStyle(
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.green[800],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      Text(
                                        '${car.seats} Seats',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: fitsGroup
                                              ? kGreyText
                                              : Colors.red[400],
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

                    const Text(
                      'Trip Details',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),

                    _InquiryTextField(
                      controller: dateController,
                      label: 'Travel Date',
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

// ---------- Small +/- counter button ----------
class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CounterButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: kPrimary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: kPrimary),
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