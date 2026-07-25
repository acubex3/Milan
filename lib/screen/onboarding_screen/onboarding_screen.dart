import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/app_export.dart';
import '../../core/constants/app_constants.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
// ─────────────────────────────────────────────
// Entrance Animation
// ─────────────────────────────────────────────

  late AnimationController _entranceController;

  late Animation<double> _headerFade;
  late Animation<Offset> _headerSlide;

  late Animation<double> _cardFade;
  late Animation<Offset> _cardSlide;

  late Animation<double> _contentFade;
  late Animation<Offset> _contentSlide;

  late Animation<double> _buttonsFade;
  late Animation<Offset> _buttonsSlide;

// ─────────────────────────────────────────────
// Feature Carousel
// ─────────────────────────────────────────────

  Timer? _featureTimer;

  int _currentFeatureIndex = 0;

// ─────────────────────────────────────────────
// Terms Acceptance
// ─────────────────────────────────────────────

  bool _termsAccepted = false;

// ─────────────────────────────────────────────
// Onboarding Features
// ─────────────────────────────────────────────

  final List<_OnboardingFeature> _features = const [
    _OnboardingFeature(
      imagePath: 'assets/images/img1.png',
      title: 'Meet New People',
      description:
          'Discover interesting people and start meaningful conversations in a welcoming community.',
    ),
    _OnboardingFeature(
      imagePath: 'assets/images/img2.png',
      title: 'Make Genuine Connections',
      description:
          'Connect with people who share your interests, thoughts, and energy through authentic conversations.',
    ),
    _OnboardingFeature(
      imagePath: 'assets/images/img3.png',
      title: 'Be Yourself',
      description:
          'Express yourself freely, share your thoughts, and enjoy conversations that feel natural and real.',
    ),
    _OnboardingFeature(
      imagePath: 'assets/images/img4.png',
      title: 'Discover Milan',
      description:
          'Explore a community designed to help you build meaningful connections and memorable conversations.',
    ),
  ];

  @override
  void initState() {
    super.initState();

// ─────────────────────────────────────────────
// Main Entrance Animation
// ─────────────────────────────────────────────

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

// Header Animation
    _headerFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.0,
          0.3,
          curve: Curves.easeOut,
        ),
      ),
    );

    _headerSlide = Tween<Offset>(
      begin: const Offset(0, -0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.0,
          0.4,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

// Image Card Animation
    _cardFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.1,
          0.5,
          curve: Curves.easeOut,
        ),
      ),
    );

    _cardSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.1,
          0.55,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

// Content Animation
    _contentFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.3,
          0.7,
          curve: Curves.easeOut,
        ),
      ),
    );

    _contentSlide = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.3,
          0.75,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

// Buttons Animation
    _buttonsFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.55,
          1.0,
          curve: Curves.easeOut,
        ),
      ),
    );

    _buttonsSlide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(
          0.55,
          1.0,
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    _entranceController.forward();

// Start automatic feature rotation.
    _startFeatureTimer();
  }

// ─────────────────────────────────────────────
// Automatic Feature Timer
// ─────────────────────────────────────────────

  void _startFeatureTimer() {
    _featureTimer?.cancel();

    _featureTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) {
        if (!mounted) return;

        setState(() {
          _currentFeatureIndex = (_currentFeatureIndex + 1) % _features.length;
        });
      },
    );
  }

// ─────────────────────────────────────────────
// Manual Feature Selection
// ─────────────────────────────────────────────

  void _selectFeature(int index) {
    if (!mounted || index == _currentFeatureIndex) {
      return;
    }

    setState(() {
      _currentFeatureIndex = index;
    });

    _startFeatureTimer();
  }

// ─────────────────────────────────────────────
// Register Validation
// ─────────────────────────────────────────────

  void _handleRegister() {
    if (!_termsAccepted) {
      _showMessage(
        'Please accept the Terms & Privacy Policy to continue.',
        icon: Icons.info_outline_rounded,
      );

      return;
    }

    context.go(
      AppRoutes.registrationStep1Screen,
    );
  }

// ─────────────────────────────────────────────
// Show Message
// ─────────────────────────────────────────────

  void _showMessage(
    String message, {
    IconData icon = Icons.info_outline_rounded,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                icon,
                color: Colors.white,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(
            20,
            0,
            20,
            20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppTheme.radiusM,
            ),
          ),
          duration: const Duration(
            seconds: 2,
          ),
        ),
      );
  }

// ─────────────────────────────────────────────
// Show Coming Soon
// ─────────────────────────────────────────────

  void _showComingSoon(
    BuildContext context,
    String pageName,
  ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                color: Colors.white,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '$pageName will be available soon.',
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(
            20,
            0,
            20,
            20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppTheme.radiusM,
            ),
          ),
          duration: const Duration(
            seconds: 2,
          ),
        ),
      );
  }

  @override
  void dispose() {
    _featureTimer?.cancel();
    _entranceController.dispose();

    super.dispose();
  }

// ─────────────────────────────────────────────
// Build Screen
// ─────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isTablet ? 520.0 : double.infinity,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
// ─────────────────────────────────────────
// Header
// ─────────────────────────────────────────

                  SlideTransition(
                    position: _headerSlide,
                    child: FadeTransition(
                      opacity: _headerFade,
                      child: const Padding(
                        padding: EdgeInsets.fromLTRB(
                          20,
                          12,
                          20,
                          0,
                        ),
                        child: _OnboardingHeader(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

// ─────────────────────────────────────────
// Static Image Area
// ─────────────────────────────────────────

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    child: AspectRatio(
                      aspectRatio: 1.15,
                      child: SlideTransition(
                        position: _cardSlide,
                        child: FadeTransition(
                          opacity: _cardFade,
                          child: _AnimatedFeatureCard(
                            feature: _features[_currentFeatureIndex],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

// ─────────────────────────────────────────
// Feature Indicators
// ─────────────────────────────────────────

                  FadeTransition(
                    opacity: _contentFade,
                    child: _FeatureIndicators(
                      count: _features.length,
                      activeIndex: _currentFeatureIndex,
                      onSelected: _selectFeature,
                    ),
                  ),

                  const SizedBox(height: 18),

// ─────────────────────────────────────────
// Static Text Area
// ─────────────────────────────────────────

                  SlideTransition(
                    position: _contentSlide,
                    child: FadeTransition(
                      opacity: _contentFade,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: _OnboardingContent(
                          feature: _features[_currentFeatureIndex],
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

// ─────────────────────────────────────────
// Terms + Buttons
// ─────────────────────────────────────────

                  SlideTransition(
                    position: _buttonsSlide,
                    child: FadeTransition(
                      opacity: _buttonsFade,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          20,
                          0,
                          20,
                          0,
                        ),
                        child: _OnboardingActions(
                          termsAccepted: _termsAccepted,
                          onTermsChanged: (value) {
                            setState(() {
                              _termsAccepted = value;
                            });
                          },
                          onTermsTap: () {
                            _showComingSoon(
                              context,
                              'Terms of Service',
                            );
                          },
                          onPrivacyTap: () {
                            _showComingSoon(
                              context,
                              'Privacy Policy',
                            );
                          },
                          onRegister: _handleRegister,
                          onLogin: () {
                            context.go(
                              AppRoutes.loginScreen,
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Feature Model
// ─────────────────────────────────────────────────────────────────────────────

class _OnboardingFeature {
  final String imagePath;
  final String title;
  final String description;

  const _OnboardingFeature({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
// Header
// ─────────────────────────────────────────────────────────────────────────────

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader();

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Color(0xFFC8185A),
          Color(0xFF6B2FA0),
        ],
      ).createShader(bounds),
      child: Text(
        AppConstants.appName,
        style: GoogleFonts.dmSans(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          letterSpacing: -0.3,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Animated Feature Card
// ─────────────────────────────────────────────────────────────────────────────

class _AnimatedFeatureCard extends StatelessWidget {
  final _OnboardingFeature feature;

  const _AnimatedFeatureCard({
    required this.feature,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(
        milliseconds: 900,
      ),
      switchInCurve: Curves.easeInOutCubic,
      switchOutCurve: Curves.easeInOutCubic,
      layoutBuilder: (
        currentChild,
        previousChildren,
      ) {
        return Stack(
          fit: StackFit.expand,
          alignment: Alignment.center,
          children: [
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },
      transitionBuilder: (
        child,
        animation,
      ) {
        final fadeAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );

        final scaleAnimation = Tween<double>(
          begin: 1.02,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
        );

        return FadeTransition(
          opacity: fadeAnimation,
          child: ScaleTransition(
            scale: scaleAnimation,
            child: child,
          ),
        );
      },
      child: _SafeFeatureImage(
        key: ValueKey(feature.imagePath),
        feature: feature,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Safe Feature Image
// ─────────────────────────────────────────────────────────────────────────────

class _SafeFeatureImage extends StatelessWidget {
  final _OnboardingFeature feature;

  const _SafeFeatureImage({
    super.key,
    required this.feature,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          AppTheme.radiusL,
        ),
        boxShadow: AppTheme.cardShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        feature.imagePath,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,

// Smooth loading.
        frameBuilder: (
          context,
          child,
          frame,
          wasSynchronouslyLoaded,
        ) {
          if (wasSynchronouslyLoaded) {
            return child;
          }

          return AnimatedOpacity(
            opacity: frame == null ? 0.0 : 1.0,
            duration: const Duration(
              milliseconds: 700,
            ),
            curve: Curves.easeInOut,
            child: child,
          );
        },

// Fallback when image is missing.
        errorBuilder: (
          context,
          error,
          stackTrace,
        ) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppTheme.brandGradient,
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.image_outlined,
              size: 48,
              color: Colors.white.withAlpha(180),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Feature Indicators
// ─────────────────────────────────────────────────────────────────────────────

class _FeatureIndicators extends StatelessWidget {
  final int count;
  final int activeIndex;
  final ValueChanged<int> onSelected;

  const _FeatureIndicators({
    required this.count,
    required this.activeIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) {
          final isActive = index == activeIndex;

          return GestureDetector(
            onTap: () => onSelected(index),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 4,
                vertical: 4,
              ),
              child: AnimatedContainer(
                duration: const Duration(
                  milliseconds: 300,
                ),
                curve: Curves.easeOutCubic,
                width: isActive ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  gradient: isActive ? AppTheme.brandGradient : null,
                  color: isActive ? null : AppTheme.textMuted.withAlpha(90),
                  borderRadius: BorderRadius.circular(
                    AppTheme.radiusFull,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Static-Size Onboarding Content
// ─────────────────────────────────────────────────────────────────────────────

class _OnboardingContent extends StatelessWidget {
  final _OnboardingFeature feature;

  const _OnboardingContent({
    required this.feature,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      width: double.infinity,
      child: AnimatedSwitcher(
        duration: const Duration(
          milliseconds: 550,
        ),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        layoutBuilder: (
          currentChild,
          previousChildren,
        ) {
          return Stack(
            alignment: Alignment.topLeft,
            children: [
              ...previousChildren,
              if (currentChild != null) currentChild,
            ],
          );
        },
        transitionBuilder: (
          child,
          animation,
        ) {
          final slideAnimation = Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
          );

          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: slideAnimation,
              child: child,
            ),
          );
        },
        child: Column(
          key: ValueKey(feature.title),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 40,
              child: Text(
                feature.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSans(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 70,
              child: Text(
                feature.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: AppTheme.textSecondary,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Onboarding Actions
// ─────────────────────────────────────────────────────────────────────────────

class _OnboardingActions extends StatelessWidget {
  final bool termsAccepted;
  final ValueChanged<bool> onTermsChanged;
  final VoidCallback onTermsTap;
  final VoidCallback onPrivacyTap;
  final VoidCallback onRegister;
  final VoidCallback onLogin;

  const _OnboardingActions({
    required this.termsAccepted,
    required this.onTermsChanged,
    required this.onTermsTap,
    required this.onPrivacyTap,
    required this.onRegister,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
// ─────────────────────────────────────────
// Terms Checkbox
// ─────────────────────────────────────────

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: termsAccepted,
                onChanged: (value) {
                  onTermsChanged(value ?? false);
                },
                activeColor: AppTheme.secondary,
                checkColor: Colors.white,
                side: BorderSide(
                  color: AppTheme.textMuted.withAlpha(150),
                  width: 1.5,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 2,
                ),
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      height: 1.5,
                      color: AppTheme.textMuted,
                    ),
                    children: [
                      const TextSpan(
                        text: 'I agree to the ',style: TextStyle(color: Colors.black),
                      ),

// Terms of Service
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GestureDetector(
                          onTap: onTermsTap,
                          child: Text(
                            'Terms of Service',
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.secondary,
                              decoration: TextDecoration.underline,
                              decorationColor: AppTheme.secondary,
                            ),
                          ),
                        ),
                      ),

                      const TextSpan(
                        text: ' & ',style: TextStyle(color: Colors.black)
                      ),

// Privacy Policy
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: GestureDetector(
                          onTap: onPrivacyTap,
                          child: Text(
                            'Privacy Policy',
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.secondary,
                              decoration: TextDecoration.underline,
                              decorationColor: AppTheme.secondary,
                            ),
                          ),
                        ),
                      ),

                      const TextSpan(
                        text: '.',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

// ─────────────────────────────────────────
// Register Button
// ─────────────────────────────────────────

        _GradientButton(
          label: 'Register',
          onPressed: onRegister,
        ),

        const SizedBox(height: 12),

// ─────────────────────────────────────────
// Login Button
// ─────────────────────────────────────────

        _OutlinedLoginButton(
          onPressed: onLogin,
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Gradient Register Button
// ─────────────────────────────────────────────────────────────────────────────

class _GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const _GradientButton({
    required this.label,
    required this.onPressed,
  });

  @override
  State<_GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<_GradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 100,
      ),
    );

    _scaleAnim = Tween<double>(
      begin: 1.0,
      end: 0.97,
    ).animate(
      CurvedAnimation(
        parent: _pressController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: GestureDetector(
        onTapDown: (_) {
          _pressController.forward();
        },
        onTapUp: (_) async {
          await _pressController.reverse();
          widget.onPressed();
        },
        onTapCancel: () {
          _pressController.reverse();
        },
        child: Container(
          height: 54,
          decoration: BoxDecoration(
            gradient: AppTheme.brandGradient,
            borderRadius: BorderRadius.circular(
              AppTheme.radiusFull,
            ),
            boxShadow: AppTheme.buttonShadow,
          ),
          alignment: Alignment.center,
          child: Text(
            widget.label,
            style: GoogleFonts.dmSans(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Outlined Login Button
// ─────────────────────────────────────────────────────────────────────────────

class _OutlinedLoginButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _OutlinedLoginButton({
    required this.onPressed,
  });

  @override
  State<_OutlinedLoginButton> createState() => _OutlinedLoginButtonState();
}

class _OutlinedLoginButtonState extends State<_OutlinedLoginButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 100,
      ),
    );

    _scaleAnim = Tween<double>(
      begin: 1.0,
      end: 0.97,
    ).animate(
      CurvedAnimation(
        parent: _pressController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: GestureDetector(
        onTapDown: (_) {
          _pressController.forward();
        },
        onTapUp: (_) async {
          await _pressController.reverse();
          widget.onPressed();
        },
        onTapCancel: () {
          _pressController.reverse();
        },
        child: Container(
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(179),
            borderRadius: BorderRadius.circular(
              AppTheme.radiusFull,
            ),
            border: Border.all(
              color: const Color(0xFFD0C0E0),
              width: 1.5,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            'Login',
            style: GoogleFonts.dmSans(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppTheme.secondary,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}
