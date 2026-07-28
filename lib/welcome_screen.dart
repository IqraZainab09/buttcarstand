import 'package:flutter/material.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isWide = size.width > 700; // tablet/web
    final bool isSmall = size.width < 360; // small phones

    final double horizontalPadding = isWide
        ? size.width * 0.15
        : (isSmall ? 16 : 24);
    final double logoSize = (size.width * 0.32).clamp(90.0, 170.0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: size.height * 0.12),

                    // Logo
                    Image.asset(
                      'assets/images/logo.png',
                      width: logoSize,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: size.height * 0.04),

                    // Heading
                    Text(
                      'Welcome to\nButt Car Stand',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: (size.width * 0.075).clamp(22.0, 38.0),
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF1D4E5F),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Subtitle
                    Text(
                      'Karianwala\'s trusted car parking\nand rental service',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: (size.width * 0.038).clamp(13.0, 16.0),
                        color: const Color(0xFF6B7280),
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: size.height * 0.05),

                    // Feature highlights - always stay in a single row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _FeatureItem(
                            icon: Icons.local_parking,
                            label: 'Safe Parking',
                            compact: isSmall,
                          ),
                        ),
                        Expanded(
                          child: _FeatureItem(
                            icon: Icons.car_rental,
                            label: 'Easy Rental',
                            compact: isSmall,
                          ),
                        ),
                        Expanded(
                          child: _FeatureItem(
                            icon: Icons.verified_user,
                            label: 'Trusted Service',
                            compact: isSmall,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: size.height * 0.06),

                    // Get Started button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1D4E5F),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.03),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Small feature card (icon + label)
class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool compact;

  const _FeatureItem({
    required this.icon,
    required this.label,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final double boxSize = compact ? 46 : 56;
    final double iconSize = compact ? 22 : 26;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: const Color(0xFF1D4E5F).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: const Color(0xFF1D4E5F), size: iconSize),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          style: TextStyle(
            fontSize: compact ? 10.5 : 12,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF374151),
          ),
        ),
      ],
    );
  }
}