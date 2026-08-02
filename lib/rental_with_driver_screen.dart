import 'package:flutter/material.dart';

const Color kPrimary = Color(0xFF1D4E5F);
const Color kAccent = Color(0xFFC9963B);
const Color kGreyText = Color(0xFF6B7280);
const Color kBg = Colors.white;

// ---------- Driver model ----------
class DriverCar {
  final String carName;
  final String driverName;
  final IconData icon;
  final double pricePerDay;
  final double rating;
  final int experienceYears;
  final bool available;

  const DriverCar({
    required this.carName,
    required this.driverName,
    required this.icon,
    required this.pricePerDay,
    required this.rating,
    required this.experienceYears,
    required this.available,
  });
}

const List<DriverCar> dummyDriverCars = [
  DriverCar(
    carName: 'Toyota Corolla',
    driverName: 'Asif Mehmood',
    icon: Icons.directions_car,
    pricePerDay: 9000,
    rating: 4.8,
    experienceYears: 6,
    available: true,
  ),
  DriverCar(
    carName: 'Honda City',
    driverName: 'Bilal Ahmed',
    icon: Icons.directions_car,
    pricePerDay: 8500,
    rating: 4.6,
    experienceYears: 4,
    available: true,
  ),
  DriverCar(
    carName: 'KIA Sportage',
    driverName: 'Waseem Butt',
    icon: Icons.airport_shuttle,
    pricePerDay: 15000,
    rating: 4.9,
    experienceYears: 9,
    available: false,
  ),
  DriverCar(
    carName: 'Toyota Hiace',
    driverName: 'Naveed Iqbal',
    icon: Icons.airport_shuttle,
    pricePerDay: 18000,
    rating: 4.7,
    experienceYears: 8,
    available: true,
  ),
];

// ---------- Rental With Driver Screen ----------
class RentalWithDriverScreen extends StatefulWidget {
  const RentalWithDriverScreen({super.key});

  @override
  State<RentalWithDriverScreen> createState() =>
      _RentalWithDriverScreenState();
}

class _RentalWithDriverScreenState extends State<RentalWithDriverScreen> {
  String searchQuery = '';

  List<DriverCar> get filteredDrivers {
    return dummyDriverCars.where((d) {
      return d.carName.toLowerCase().contains(searchQuery.toLowerCase()) ||
          d.driverName.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature coming soon')),
    );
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
                    Row(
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
                            child: const Icon(
                              Icons.arrow_back,
                              color: kPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Rental with Driver',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: kPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Sit back, our driver takes you there',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: kGreyText,
                      ),
                    ),
                  ],
                ),
              ),

              // ---------- Search bar ----------
              Transform.translate(
                offset: const Offset(0, -20),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: hPad),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                        });
                      },
                      decoration: const InputDecoration(
                        hintText: 'Search car or driver name...',
                        hintStyle: TextStyle(
                          color: kGreyText,
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: kAccent,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ),
              ),

              // ---------- Driver list ----------
              Padding(
                padding: EdgeInsets.fromLTRB(hPad, 0, hPad, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Available Drivers',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 12),

                    filteredDrivers.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 30),
                            child: Center(
                              child: Text(
                                'No drivers found',
                                style: TextStyle(color: kGreyText),
                              ),
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredDrivers.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: DriverCarCard(
                                  driverCar: filteredDrivers[index],
                                  onBook: () {
                                    if (filteredDrivers[index].available) {
                                      _showComingSoon(
                                        'Booking ${filteredDrivers[index].driverName}',
                                      );
                                    }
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

// ---------- Driver car card ----------
class DriverCarCard extends StatelessWidget {
  final DriverCar driverCar;
  final VoidCallback onBook;

  const DriverCarCard({
    super.key,
    required this.driverCar,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: kPrimary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  driverCar.icon,
                  color: kPrimary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      driverCar.carName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Driver: ${driverCar.driverName} • ${driverCar.experienceYears} yrs exp',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: kGreyText,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Rs. ${driverCar.pricePerDay.toInt()}/day',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: kPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: driverCar.available
                      ? Colors.green.withValues(alpha: 0.12)
                      : Colors.red.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  driverCar.available ? 'Available' : 'Booked',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: driverCar.available
                        ? Colors.green[800]
                        : Colors.red[800],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: driverCar.available ? onBook : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimary,
                disabledBackgroundColor: const Color(0xFFD1D5DB),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              child: Text(
                driverCar.available ? 'Book Now' : 'Not Available',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}