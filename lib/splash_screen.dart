import 'package:flutter/material.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // =========================================================
  // ENTRANCE ANIMATION
  // =========================================================

  late final AnimationController _entryController;

  late final Animation<double> _fadeAnim;

  late final Animation<double> _scaleAnim;

  // =========================================================
  // PULSE ANIMATION
  // =========================================================

  late final AnimationController _pulseController;

  late final Animation<double> _pulseAnim;

  // =========================================================
  // LOADING DOTS ANIMATION
  // =========================================================

  late final AnimationController _dotsController;

  @override
  void initState() {
    super.initState();

    // =======================================================
    // 1. ENTRANCE ANIMATION
    // Fade + Zoom-in
    // =======================================================

    _entryController = AnimationController(
      vsync: this,

      duration: const Duration(
        milliseconds: 1000,
      ),
    );

    _fadeAnim = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entryController,

        curve: Curves.easeOut,
      ),
    );

    // Logo ab 0.7 scale se start hoga
    // Is se logo pehle se zyada zoomed feel hoga

    _scaleAnim = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entryController,

        curve: Curves.elasticOut,
      ),
    );

    // =======================================================
    // 2. GENTLE PULSE ANIMATION
    // =======================================================

    _pulseController = AnimationController(
      vsync: this,

      duration: const Duration(
        milliseconds: 1400,
      ),
    );

    _pulseAnim = Tween<double>(
      begin: 1.0,
      end: 1.04,
    ).animate(
      CurvedAnimation(
        parent: _pulseController,

        curve: Curves.easeInOut,
      ),
    );

    // =======================================================
    // 3. LOADING DOTS ANIMATION
    // =======================================================

    _dotsController = AnimationController(
      vsync: this,

      duration: const Duration(
        milliseconds: 1200,
      ),
    )..repeat();

    // Start entrance animation

    _entryController.forward().then((_) {
      if (mounted) {
        _pulseController.repeat(
          reverse: true,
        );
      }
    });

    // =======================================================
    // MOVE TO WELCOME SCREEN
    // =======================================================

    Future.delayed(
      const Duration(
        milliseconds: 2600,
      ),
      () {
        if (!mounted) return;

        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(
              milliseconds: 500,
            ),

            pageBuilder: (
              _,
              animation,
              secondaryAnimation,
            ) {
              return const WelcomeScreen();
            },

            transitionsBuilder: (
              _,
              animation,
              secondaryAnimation,
              child,
            ) {
              return FadeTransition(
                opacity: animation,

                child: child,
              );
            },
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _entryController.dispose();

    _pulseController.dispose();

    _dotsController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // =======================================================
    // LOGO SIZE
    // =======================================================

    // Pehle 0.55 tha
    // Ab logo 0.65 width use karega

    final double logoWidth =
        (size.width * 0.65).clamp(
      210.0,
      450.0,
    );

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              // =================================================
              // LOGO
              // =================================================

              AnimatedBuilder(
                animation: Listenable.merge([
                  _entryController,
                  _pulseController,
                ]),

                builder: (
                  context,
                  child,
                ) {
                  final double combinedScale =
                      _scaleAnim.value *
                      _pulseAnim.value;

                  return Opacity(
                    opacity: _fadeAnim.value,

                    child: Transform.scale(
                      scale: combinedScale,

                      child: child,
                    ),
                  );
                },

                child: Image.asset(
                  'assets/images/logo.png',

                  width: logoWidth,

                  fit: BoxFit.contain,
                ),
              ),

              // =================================================
              // SPACE BETWEEN LOGO AND DOTS
              // =================================================

              SizedBox(
                height: size.height * 0.05,
              ),

              // =================================================
              // ANIMATED LOADING DOTS
              // =================================================

              FadeTransition(
                opacity: _fadeAnim,

                child: AnimatedBuilder(
                  animation: _dotsController,

                  builder: (
                    context,
                    child,
                  ) {
                    return Row(
                      mainAxisSize:
                          MainAxisSize.min,

                      children: List.generate(
                        3,

                        (index) {
                          final double delay =
                              index * 0.2;

                          final double t =
                              ((_dotsController.value -
                                          delay) %
                                      1.0)
                                  .clamp(
                                0.0,
                                1.0,
                              );

                          // Dot bounce animation

                          final double bounce =
                              (t < 0.5)
                                  ? (t * 2)
                                  : (2 - t * 2);

                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 5,
                            ),

                            child: Transform.translate(
                              offset: Offset(
                                0,
                                -6 * bounce,
                              ),

                              child: Container(
                                width: 9,

                                height: 9,

                                decoration:
                                    const BoxDecoration(
                                  color:
                                      Color(0xFF1D4E5F),

                                  shape:
                                      BoxShape.circle,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}