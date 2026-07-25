import 'dart:math' as math;
import 'package:auth_ui/widgets/button/primary_btn.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../routes/app_routes.dart';

class RegistrationStep3Screen extends StatefulWidget {
  const RegistrationStep3Screen({super.key});

  @override
  State<RegistrationStep3Screen> createState() =>
      _RegistrationStep3ScreenState();
}

class _RegistrationStep3ScreenState extends State<RegistrationStep3Screen>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late AnimationController _entranceController;

  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _pulseAnim;

  bool _isVerifying = false;
  bool _isVerified = false;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.97, end: 1.03).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOut),
    );
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero)
        .animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );
    _entranceController.forward();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    _entranceController.dispose();
    super.dispose();
  }

  Future<void> _onVerifyMe() async {
    setState(() => _isVerifying = true);
    await Future.delayed(const Duration(milliseconds: 1800));
    if (mounted) {
      setState(() {
        _isVerifying = false;
        _isVerified = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isTablet ? 520.0 : double.infinity,
              ),
              child: Column(
                children: [
                  // ── App Bar ──────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () =>
                              context.go(AppRoutes.registrationStep2Screen),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(180),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 16,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ),
                        const Expanded(
                          child: Center(
                            child: Text(
                              'Verify Identity',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 36),
                      ],
                    ),
                  ),

                  // ── Progress Bar ─────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 0.75,
                        minHeight: 4,
                        backgroundColor: AppTheme.divider,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppTheme.primary,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // ── Content ──────────────────────────────────────
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: [
                              Text(
                                'Smile for the Camera',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.dmSans(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textPrimary,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Secure your account with a quick face scan.\nThis helps us ensure it\'s really you.',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.dmSans(
                                  fontSize: 14,
                                  color: AppTheme.textSecondary,
                                  height: 1.5,
                                ),
                              ),

                              const SizedBox(height: 36),

                              // ── Face Scan Circle ─────────────────
                              ScaleTransition(
                                scale: _pulseAnim,
                                child: SizedBox(
                                  width: 240,
                                  height: 240,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      // Animated dashed border
                                      AnimatedBuilder(
                                        animation: _rotationController,
                                        builder: (_, __) => Transform.rotate(
                                          angle:
                                          _rotationController.value *
                                              2 *
                                              math.pi,
                                          child: CustomPaint(
                                            size: const Size(240, 240),
                                            painter: _DashedCirclePainter(
                                              color: _isVerified
                                                  ? AppTheme.success
                                                  : AppTheme.primary,
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Gradient ring
                                      Container(
                                        width: 220,
                                        height: 220,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: SweepGradient(
                                            colors: [
                                              const Color(
                                                0xFF00D4FF,
                                              ).withAlpha(180),
                                              const Color(
                                                0xFFC8185A,
                                              ).withAlpha(180),
                                              const Color(
                                                0xFF6B2FA0,
                                              ).withAlpha(180),
                                              const Color(
                                                0xFF00D4FF,
                                              ).withAlpha(180),
                                            ],
                                          ),
                                        ),
                                      ),

                                      // Inner white circle with image
                                      Container(
                                        width: 210,
                                        height: 210,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: ClipOval(
                                          child: Image.network(
                                            'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400&h=400&fit=crop&crop=face',
                                            fit: BoxFit.cover,
                                            semanticLabel:
                                            'Young woman with curly brown hair smiling at camera wearing a dark blazer in a bright office setting',
                                            errorBuilder: (_, __, ___) =>
                                                Container(
                                                  color: const Color(
                                                    0xFFE8D8F8,
                                                  ),
                                                  child: const Icon(
                                                    Icons.face_rounded,
                                                    size: 80,
                                                    color: AppTheme.textMuted,
                                                  ),
                                                ),
                                          ),
                                        ),
                                      ),

                                      // Verified checkmark overlay
                                      if (_isVerified)
                                        Positioned(
                                          bottom: 10,
                                          right: 10,
                                          child: Container(
                                            width: 40,
                                            height: 40,
                                            decoration: const BoxDecoration(
                                              color: AppTheme.success,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.check_rounded,
                                              color: Colors.white,
                                              size: 22,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 36),

                              // ── Verify Me Button ─────────────────
                              GestureDetector(
                                onTap: _isVerified ? null : _onVerifyMe,
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  width: double.infinity,
                                  height: 54,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: _isVerified
                                          ? [AppTheme.success, AppTheme.success]
                                          : [
                                        const Color(0xFFC8185A),
                                        const Color(0xFF6B2FA0),
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      AppTheme.radiusFull,
                                    ),
                                    boxShadow: AppTheme.buttonShadow,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      if (_isVerifying)
                                        const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      else ...[
                                        Icon(
                                          _isVerified
                                              ? Icons.verified_rounded
                                              : Icons
                                              .face_retouching_natural_rounded,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          _isVerified
                                              ? 'Verified!'
                                              : 'Verify Me',
                                          style: GoogleFonts.dmSans(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              // ── Biometric Notice ─────────────────
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(
                                    AppTheme.radiusM,
                                  ),
                                  boxShadow: AppTheme.cardShadow,
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEDE0FF),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.lock_outline_rounded,
                                        size: 18,
                                        color: AppTheme.secondary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          style: GoogleFonts.dmSans(
                                            fontSize: 13,
                                            color: AppTheme.textSecondary,
                                            height: 1.5,
                                          ),
                                          children: [
                                            const TextSpan(
                                              text: 'Your biometric data is ',
                                            ),
                                            TextSpan(
                                              text: 'fully encrypted',
                                              style: GoogleFonts.dmSans(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                color: AppTheme.textPrimary,
                                              ),
                                            ),
                                            const TextSpan(
                                              text:
                                              ' and never stored on our servers. Verification happens instantly on your device.',
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              // // ── Next Step ────────────────────────
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: AnimatedOpacity(
                                  duration: const Duration(milliseconds: 300),
                                  opacity: _isVerified ? 1.0 : 0.5,
                                  child: IgnorePointer(
                                    ignoring: !_isVerified,
                                    child: PrimaryBtn(
                                      label: 'Next',
                                      icon: Icons.arrow_forward_rounded,
                                      onTap: () => context.go(
                                        AppRoutes.registrationStep4Screen,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // GestureDetector(
                              //   onTap: _isVerified
                              //       ? () => context.go(
                              //     AppRoutes.registrationStep4Screen,
                              //   )
                              //       : null,
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.center,
                              //     children: [
                              //       Text(
                              //         'Next Step',
                              //         style: GoogleFonts.dmSans(
                              //           fontSize: 14,
                              //           fontWeight: FontWeight.w600,
                              //           color: _isVerified
                              //               ? AppTheme.textSecondary
                              //               : AppTheme.textMuted,
                              //         ),
                              //       ),
                              //       const SizedBox(width: 4),
                              //       Icon(
                              //         Icons.arrow_forward_rounded,
                              //         size: 16,
                              //         color: _isVerified
                              //             ? AppTheme.textSecondary
                              //             : AppTheme.textMuted,
                              //       ),
                              //     ],
                              //   ),
                              // ),

                              const SizedBox(height: 32),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Dashed Circle Painter ──────────────────────────────────────────────────────
class _DashedCirclePainter extends CustomPainter {
  final Color color;
  const _DashedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withAlpha(180)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 2;
    const dashCount = 24;
    const dashAngle = (2 * math.pi) / dashCount;
    const gapFraction = 0.4;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * dashAngle;
      final sweepAngle = dashAngle * (1 - gapFraction);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter oldDelegate) =>
      oldDelegate.color != color;
}
