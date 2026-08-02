import 'package:flutter/material.dart';
import 'parking_screen.dart';
import 'self_drive_rental_screen.dart';
import 'rental_with_driver_screen.dart';
import 'hill_station_tours_screen.dart';
import 'wedding_event_car_screen.dart';

const Color kPrimary = Color(0xFF1D4E5F);
const Color kAccent = Color(0xFFC9963B);
const Color kGreyText = Color(0xFF6B7280);
const Color kBg = Colors.white;

// ---------- Car model ----------
class Car {
  final String name;
  final String type;
  final IconData icon;
  final double pricePerDay;
  final double rating;
  final int seats;
  final String transmission;
  final bool available;

  const Car({
    required this.name,
    required this.type,
    required this.icon,
    required this.pricePerDay,
    required this.rating,
    required this.seats,
    required this.transmission,
    required this.available,
  });
}

const List<Car> dummyCars = [
  Car(
    name: 'Toyota Corolla',
    type: 'Sedan',
    icon: Icons.directions_car,
    pricePerDay: 6000,
    rating: 4.7,
    seats: 5,
    transmission: 'Automatic',
    available: true,
  ),
  Car(
    name: 'Honda Civic',
    type: 'Sedan',
    icon: Icons.directions_car,
    pricePerDay: 7500,
    rating: 4.8,
    seats: 5,
    transmission: 'Automatic',
    available: true,
  ),
  Car(
    name: 'Suzuki Alto',
    type: 'Hatchback',
    icon: Icons.directions_car_filled,
    pricePerDay: 3500,
    rating: 4.3,
    seats: 4,
    transmission: 'Manual',
    available: true,
  ),
  Car(
    name: 'KIA Sportage',
    type: 'SUV',
    icon: Icons.airport_shuttle,
    pricePerDay: 12000,
    rating: 4.9,
    seats: 5,
    transmission: 'Automatic',
    available: false,
  ),
  Car(
    name: 'Toyota Hiace',
    type: 'Van',
    icon: Icons.airport_shuttle,
    pricePerDay: 15000,
    rating: 4.6,
    seats: 12,
    transmission: 'Manual',
    available: true,
  ),
  Car(
    name: 'Suzuki Bolan',
    type: 'Van',
    icon: Icons.local_shipping,
    pricePerDay: 5000,
    rating: 4.1,
    seats: 8,
    transmission: 'Manual',
    available: true,
  ),
];

// ---------- Service model ----------
class ServiceItem {
  final String label;
  final String subtitle;
  final String imagePath;

  const ServiceItem({
    required this.label,
    required this.subtitle,
    required this.imagePath,
  });
}

const List<ServiceItem> services = [
  ServiceItem(
    label: 'Car Parking',
    subtitle: 'Safe daily & monthly parking',
    imagePath: 'assets/images/service_parking.jpg',
  ),
  ServiceItem(
    label: 'Self-Drive Rental',
    subtitle: 'Rent a car and drive it yourself',
    imagePath: 'assets/images/service_self_drive.jpg',
  ),
  ServiceItem(
    label: 'Rental with Driver',
    subtitle: 'Sit back, our driver takes you there',
    imagePath: 'assets/images/service_with_driver.jpg',
  ),
  ServiceItem(
    label: 'Hill Station Tours',
    subtitle: 'Trips to Murree, Naran, Swat & more',
    imagePath: 'assets/images/service_outstation.jpg',
  ),
  ServiceItem(
    label: 'Wedding / Event Car',
    subtitle: 'Decorated car for your special day',
    imagePath: 'assets/images/service_wedding.jpg',
  ),
  ServiceItem(
    label: 'Monthly Parking Package',
    subtitle: 'Discounted rate for daily parkers',
    imagePath: 'assets/images/service_monthly_package.jpg',
  ),
];

const List<String> carTypeFilters = [
  'All',
  'Sedan',
  'SUV',
  'Van',
  'Hatchback',
];

// ---------- Home Screen ----------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedFilter = 'All';
  String searchQuery = '';

  List<Car> get filteredCars {
    return dummyCars.where((car) {
      final matchesFilter =
          selectedFilter == 'All' || car.type == selectedFilter;

      final matchesSearch = car.name
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

      return matchesFilter && matchesSearch;
    }).toList();
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isWide = size.width > 700;
    final double hPad = isWide ? size.width * 0.08 : 20;

    return Scaffold(
      backgroundColor: kBg,

      // ---------- Side menu ----------
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: kPrimary.withValues(alpha: 0.1),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: kPrimary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Guest User',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Not logged in',
                          style: TextStyle(
                            fontSize: 12,
                            color: kGreyText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Divider(height: 1),

              _DrawerTile(
                icon: Icons.home_outlined,
                label: 'Home',
                onTap: () => Navigator.pop(context),
              ),

              _DrawerTile(
                icon: Icons.local_parking_outlined,
                label: 'Parking',
                onTap: () {
                  Navigator.pop(context);
                  _showComingSoon('Parking');
                },
              ),

              _DrawerTile(
                icon: Icons.receipt_long_outlined,
                label: 'My Bookings',
                onTap: () {
                  Navigator.pop(context);
                  _showComingSoon('My Bookings');
                },
              ),

              _DrawerTile(
                icon: Icons.star_border,
                label: 'Favorites',
                onTap: () {
                  Navigator.pop(context);
                  _showComingSoon('Favorites');
                },
              ),

              _DrawerTile(
                icon: Icons.settings_outlined,
                label: 'Settings',
                onTap: () {
                  Navigator.pop(context);
                  _showComingSoon('Settings');
                },
              ),

              const Spacer(),

              const Divider(height: 1),

              _DrawerTile(
                icon: Icons.logout,
                label: 'Logout',
                onTap: () {
                  Navigator.pop(context);
                  _showComingSoon('Logout');
                },
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ---------- Header ----------
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  hPad,
                  12,
                  hPad,
                  36,
                ),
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        // Hamburger menu
                        Builder(
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                Scaffold.of(context).openDrawer();
                              },
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.menu,
                                  color: kPrimary,
                                ),
                              ),
                            );
                          },
                        ),

                        // Guest profile
                        GestureDetector(
                          onTap: () {
                            _showComingSoon('Profile');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Row(
                              children: const [
                                CircleAvatar(
                                  radius: 14,
                                  backgroundColor: kPrimary,
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Guest',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: kPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Welcome to Butt Car Stand!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: kPrimary,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Find & rent your ride in Karianwala',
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
                offset: const Offset(0, -22),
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
                        hintText: 'Search a car... (e.g. Corolla)',
                        hintStyle: TextStyle(
                          color: kGreyText,
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: kAccent,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ---------- Main content ----------
              Padding(
                padding: EdgeInsets.fromLTRB(
                  hPad,
                  0,
                  hPad,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ---------- NEW BRANDED BANNER ----------
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: AspectRatio(
                        aspectRatio: 2.05,
                        child: Image.asset(
                          'assets/images/butt_car_stand_banner.png',
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (
                            context,
                            error,
                            stackTrace,
                          ) {
                            return Container(
                              color: kPrimary,
                              alignment: Alignment.center,
                              child: const Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image_not_supported_outlined,
                                    color: Colors.white,
                                    size: 36,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Banner image not found',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // ---------- Services ----------
                    const Text(
                      'Services',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2937),
                      ),
                    ),

                    const SizedBox(height: 12),

                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      itemCount: services.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.85,
                      ),
                      itemBuilder: (context, index) {
                        final service = services[index];

                        return ServicePhotoCard(
                          service: service,
                          onTap: () {
                            if (service.label == 'Car Parking') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ParkingScreen(),
                                ),
                              );
                            } else if (service.label == 'Self-Drive Rental') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const SelfDriveRentalScreen(),
                                ),
                              );
                            } else if (service.label == 'Rental with Driver') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const RentalWithDriverScreen(),
                                ),
                              );
                            } else if (service.label == 'Hill Station Tours') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const HillStationToursScreen(),
                                ),
                              );
                            }  else if (service.label == 'Wedding / Event Car') {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const WeddingEventCarScreen(),
    ),
  );
  } else {
                              _showComingSoon(service.label);
                            }
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------- Available cars ----------
                    const Text(
                      'Available Cars',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1F2937),
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: carTypeFilters.length,
                        itemBuilder: (context, index) {
                          final filter = carTypeFilters[index];
                          final isSelected =
                              filter == selectedFilter;

                          return Padding(
                            padding: const EdgeInsets.only(
                              right: 8,
                            ),
                            child: ChoiceChip(
                              label: Text(filter),
                              selected: isSelected,
                              onSelected: (_) {
                                setState(() {
                                  selectedFilter = filter;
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
                                fontSize: 13,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(20),
                                side: BorderSide.none,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    filteredCars.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 30,
                            ),
                            child: Center(
                              child: Text(
                                'No cars found',
                                style: TextStyle(
                                  color: kGreyText,
                                ),
                              ),
                            ),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            physics:
                                const NeverScrollableScrollPhysics(),
                            itemCount: filteredCars.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 12,
                                ),
                                child: CarCard(
                                  car: filteredCars[index],
                                ),
                              );
                            },
                          ),

                    const SizedBox(height: 24),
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

// ---------- Drawer tile ----------
class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: kPrimary,
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: onTap,
    );
  }
}

// ---------- Service photo card ----------
class ServicePhotoCard extends StatelessWidget {
  final ServiceItem service;
  final VoidCallback onTap;

  const ServicePhotoCard({
    super.key,
    required this.service,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          fit: StackFit.expand,
          children: [

            Image.asset(
              service.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) {
                return Container(
                  color: kPrimary.withValues(alpha: 0.15),
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: kPrimary,
                    size: 32,
                  ),
                );
              },
            ),

            Container(
              color: Colors.black.withValues(alpha: 0.32),
            ),

            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                      CrossAxisAlignment.center,
                  children: [

                    Text(
                      service.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      service.subtitle,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(
                          alpha: 0.9,
                        ),
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- Car card ----------
class CarCard extends StatelessWidget {
  final Car car;

  const CarCard({
    super.key,
    required this.car,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        children: [

          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: kPrimary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              car.icon,
              color: kPrimary,
              size: 28,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  car.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  '${car.type} • ${car.seats} Seats • ${car.transmission}',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: kGreyText,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [

                    const Icon(
                      Icons.star,
                      size: 14,
                      color: Colors.amber,
                    ),

                    const SizedBox(width: 3),

                    Text(
                      '${car.rating}',
                      style: const TextStyle(
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Text(
                      'Rs. ${car.pricePerDay.toInt()}/day',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: kPrimary,
                      ),
                    ),
                  ],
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
              color: car.available
                  ? Colors.green.withValues(alpha: 0.12)
                  : Colors.red.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              car.available ? 'Available' : 'Rented',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: car.available
                    ? Colors.green[800]
                    : Colors.red[800],
              ),
            ),
          ),
        ],
      ),
    );
  }
}