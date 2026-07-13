import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glasses_painter.dart';
import '../../widgets/misc_widgets.dart';
import '../auth/login_screen.dart';

class OnboardingPageData {
  final String title;
  final String description;
  final String buttonLabel;
  final IconData icon;
  final Color accent;

  const OnboardingPageData({
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.icon,
    required this.accent,
  });
}

const _pages = [
  OnboardingPageData(
    title: 'Find Your Perfect Pair',
    description:
        'Explore our wide collection of glasses tailored just for you.',
    buttonLabel: 'Next',
    icon: Icons.remove_red_eye_outlined,
    accent: AppColors.primary,
  ),
  OnboardingPageData(
    title: 'Discover Your Style',
    description:
        'Browse a wide range of eyeglasses and sunglasses designed for every look and lifestyle.',
    buttonLabel: 'Next',
    icon: Icons.face_retouching_natural,
    accent: AppColors.primary,
  ),
  OnboardingPageData(
    title: 'Shop With Confidence',
    description:
        'Find your perfect glasses, save your favorites, and order easily in just a few taps.',
    buttonLabel: 'Get Started',
    icon: Icons.shopping_bag_outlined,
    accent: AppColors.primary,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  void _finish() {
    context.read<AuthProvider>().completeOnboarding();
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  void _next() {
    if (_index == _pages.length - 1) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Vision Glasses',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: AppColors.primary),
                  ),
                  TextButton(
                    onPressed: _finish,
                    child: Text(
                      'Skip',
                      style: TextStyle(color: context.colors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) => _OnboardingPage(data: _pages[i]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  DotsIndicator(count: _pages.length, activeIndex: _index),
                  const SizedBox(height: AppSpacing.lg),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _next,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_pages[_index].buttonLabel),
                          const SizedBox(width: 6),
                          const Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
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

class _OnboardingPage extends StatelessWidget {
  final OnboardingPageData data;
  const _OnboardingPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    data.accent.withValues(alpha: 0.12),
                    data.accent.withValues(alpha: 0.03),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    data.icon,
                    size: 60,
                    color: data.accent.withValues(alpha: 0.25),
                  ),
                  SizedBox(
                    width: 180,
                    height: 90,
                    child: GlassesArt(
                      frameColor: data.accent,
                      background: Colors.transparent,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontSize: 22),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
