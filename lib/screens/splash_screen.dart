
import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import 'dashboard_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.75,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(
      begin: -7,
      end: 7,
    ).animate(
      CurvedAnimation(
        parent: _floatController,
        curve: Curves.easeInOut,
      ),
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -75,
              right: -65,
              child: _circle(210, const Color(0xFFDCEFFA)),
            ),
            Positioned(
              bottom: -85,
              left: -65,
              child: _circle(220, const Color(0xFFFFE9D9)),
            ),

            Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 10),

                        // Weather Illustration Card
                        AnimatedBuilder(
                          animation: _floatAnimation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, _floatAnimation.value),
                              child: child,
                            );
                          },
                          child: Container(
                            height: 245,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFBDE7F4),
                                  Color(0xFFE4F4FA),
                                  Color(0xFFFFE7D5),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(35),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF8BBBCB)
                                      .withValues(alpha: 0.22),
                                  blurRadius: 25,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Positioned(
                                  top: 22,
                                  left: 25,
                                  child: _circle(
                                    45,
                                    Colors.white.withValues(alpha: 0.45),
                                  ),
                                ),
                                Positioned(
                                  bottom: 25,
                                  right: 25,
                                  child: _circle(
                                    65,
                                    Colors.white.withValues(alpha: 0.4),
                                  ),
                                ),
                                const Positioned(
                                  top: 28,
                                  right: 35,
                                  child: Icon(
                                    Icons.wb_sunny_rounded,
                                    color: Color(0xFFFFA83D),
                                    size: 85,
                                  ),
                                ),
                                const Positioned(
                                  left: 30,
                                  bottom: 48,
                                  child: Icon(
                                    Icons.cloud_rounded,
                                    color: Colors.white,
                                    size: 115,
                                  ),
                                ),
                                const Positioned(
                                  right: 25,
                                  bottom: 35,
                                  child: Icon(
                                    Icons.cloud_rounded,
                                    color: Color(0xFFEAF6FA),
                                    size: 90,
                                  ),
                                ),
                                Positioned(
                                  top: 20,
                                  left: 22,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.75,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Row(
                                      children: [
                                        Icon(
                                          Icons.wb_sunny_outlined,
                                          size: 15,
                                          color: Color(0xFFE69A39),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          'LIVE WEATHER',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF30445A),
                                            letterSpacing: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 16,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 17,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(
                                        alpha: 0.85,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'A beautiful day awaits!',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF344B62),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),

                        // App Name
                        const Text(
                          'Weatherly',
                          style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.w800,
                            color: AppColors.deepNavy,
                            letterSpacing: 0.5,
                          ),
                        ),

                        const SizedBox(height: 9),

                        const Text(
                          'Your weather, beautifully explained',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.mutedText,
                            letterSpacing: 0.3,
                          ),
                        ),

                        const SizedBox(height: 35),

                        // Loading Indicator
                        SizedBox(
                          height: 34,
                          width: 34,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: AppColors.deepNavy,
                            backgroundColor: Color(0xFFDCEAF0),
                          ),
                        ),

                        const SizedBox(height: 13),

                        const Text(
                          'Preparing your weather...',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
