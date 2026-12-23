import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/motif.dart';
import '../services/app_state.dart';
import '../widgets/motif_artwork_painter.dart';
import 'auth_screen.dart';
import 'main_shell.dart';

class WelcomeScreen extends StatefulWidget {
  final AppState appState;
  final bool openedFromAbout;

  const WelcomeScreen({
    super.key,
    required this.appState,
    this.openedFromAbout = false,
  });

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;

  static const _slides = [
    (
      title: 'Why Cultural Motifs Matter',
      subtitle:
          'Traditional motifs are living stories passed across generations—from dawn Kolam thresholds in Tamil Nadu to Kerala Athapookkalam, Warli murals, and Patan Patola.',
      artwork: MotifArtworkType.sikkuKolam,
      bg: Color(0xFF8C3220),
      palette: [Colors.white, AppColors.terracotta, AppColors.gold],
      badge: 'Living Heritage',
    ),
    (
      title: 'Explore Sacred Geometry Across States',
      subtitle:
          'Learn cultural background, historical meaning, traditional colours, and state-by-state traditions across India.',
      artwork: MotifArtworkType.sacredLotusMandala,
      bg: Color(0xFF231814),
      palette: [
        AppColors.gold,
        AppColors.terracotta,
        AppColors.maroon,
        AppColors.heritageGreen,
      ],
      badge: 'Cultural Library',
    ),
    (
      title: 'Design & Combine Your Own Motifs',
      subtitle:
          'Choose traditional backgrounds, combine multiple motif patterns, rotate, resize, preview, save to SQLite, and export PNG or JPG artwork.',
      artwork: MotifArtworkType.diwaliRangoli,
      bg: Color(0xFFF7E5C8),
      palette: [
        AppColors.terracotta,
        AppColors.gold,
        AppColors.maroon,
        AppColors.heritageGreen,
      ],
      badge: 'Motif Designer',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishWelcome() async {
    await widget.appState.completeOnboarding();
    if (!mounted) return;
    if (widget.openedFromAbout) {
      Navigator.of(context).pop();
    } else if (widget.appState.isAuthenticated) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => MainShell(appState: widget.appState),
        ),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => AuthScreen(appState: widget.appState),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const SizedBox(
                        width: 32,
                        height: 32,
                        child: CustomPaint(painter: MotiflyLogoPainter()),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Motifly Designer',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.maroon,
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: _finishWelcome,
                    child: Text(widget.openedFromAbout ? 'Close' : 'Skip'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _pageIndex = i),
                itemBuilder: (context, index) {
                  final s = _slides[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 230,
                          height: 230,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32),
                            border: Border.all(
                              color: AppColors.gold.withValues(alpha: 0.6),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: CustomPaint(
                            painter: MotifArtworkPainter(
                              type: s.artwork,
                              palette: s.palette,
                              backgroundColor: s.bg,
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.heritageGreenSoft,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            s.badge,
                            style: const TextStyle(
                              color: AppColors.heritageGreen,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          s.title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          s.subtitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(_slides.length, (i) {
                      final active = i == _pageIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(right: 8),
                        width: active ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.terracotta
                              : AppColors.borderWarm,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      );
                    }),
                  ),
                  FilledButton.icon(
                    onPressed: () {
                      if (_pageIndex < _slides.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      } else {
                        _finishWelcome();
                      }
                    },
                    icon: Icon(
                      _pageIndex == _slides.length - 1
                          ? Icons.login_rounded
                          : Icons.arrow_forward_rounded,
                    ),
                    label: Text(
                      _pageIndex == _slides.length - 1
                          ? 'Get Started'
                          : 'Next',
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
