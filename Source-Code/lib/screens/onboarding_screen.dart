import 'package:material_ui/material_ui.dart';

import '../theme/brand_identity.dart';
import '../widgets/measora_logo.dart';
import '../widgets/onboarding_illustrations.dart';

/// Attractive multi-slide onboarding flow with animated vector illustrations.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentIndex = 0;

  static const List<_OnboardingSlide> _slides = [
    _OnboardingSlide(
      eyebrow: 'PRECISION FIRST',
      title: 'Measure with effortless accuracy',
      description:
          'Capture lengths, areas, volumes, and weights in metric or imperial units—engineered for clarity and offline reliability.',
      artwork: OnboardingArtworkType.precision,
      factLabel: 'TIP: Repeat critical readings twice to eliminate parallax error.',
    ),
    _OnboardingSlide(
      eyebrow: 'SMART INSIGHTS',
      title: 'Compare values side by side',
      description:
          'Instantly calculate differences and ratios between two measurements so every decision stays grounded in real numbers.',
      artwork: OnboardingArtworkType.compare,
      factLabel: 'FACT: 1 meter equals 3.2808 feet and 39.37 inches.',
    ),
    _OnboardingSlide(
      eyebrow: 'OFFLINE LIBRARY',
      title: 'Learn fast & save everything locally',
      description:
          'Access concise measurement guides anytime and keep your complete project history safely stored on your device.',
      artwork: OnboardingArtworkType.learnAndSave,
      factLabel: 'PRIVACY: Your records stay locally on this phone—no login needed.',
    ),
  ];

  bool get _isLastSlide => _currentIndex == _slides.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (_isLastSlide) {
      widget.onComplete();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: BrandIdentity.brandGradient),
        child: SafeArea(
          child: Column(
            children: [
              // Top bar with logo & skip button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
                child: Row(
                  children: [
                    const MeasoraLogo(size: 34, showBadge: false, onDark: true),
                    const SizedBox(width: 10),
                    Text(
                      BrandIdentity.wordmark,
                      style: textTheme.titleSmall?.copyWith(
                        color: BrandIdentity.warmCream,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.4,
                      ),
                    ),
                    const Spacer(),
                    if (!_isLastSlide)
                      TextButton(
                        onPressed: widget.onComplete,
                        style: TextButton.styleFrom(
                          foregroundColor: BrandIdentity.champagneGold,
                        ),
                        child: const Text('Skip'),
                      ),
                  ],
                ),
              ),

              // Swipeable illustration + educational slide content
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _slides.length,
                  onPageChanged: (index) =>
                      setState(() => _currentIndex = index),
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Expanded(
                            flex: 5,
                            child: Center(
                              child: OnboardingIllustration(
                                type: slide.artwork,
                                size: 220,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 4,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? BrandIdentity.darkSurface
                                    : BrandIdentity.creamCard,
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: BrandIdentity.burnishedGold
                                      .withValues(alpha: 0.35),
                                ),
                              ),
                              child: SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      slide.eyebrow,
                                      style: textTheme.labelMedium?.copyWith(
                                        color: BrandIdentity.mutedGold,
                                        letterSpacing: 1.5,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      slide.title,
                                      style: textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        height: 1.2,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      slide.description,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colors.onSurfaceVariant,
                                        height: 1.45,
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colors.secondary
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        slide.factLabel,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: isDark
                                              ? BrandIdentity.champagneGold
                                              : BrandIdentity.deepIndigo,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Animated dot indicator + action button
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Row(
                  children: [
                    Row(
                      children: List.generate(_slides.length, (index) {
                        final active = index == _currentIndex;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.only(right: 8),
                          height: 8,
                          width: active ? 28 : 8,
                          decoration: BoxDecoration(
                            color: active
                                ? BrandIdentity.burnishedGold
                                : BrandIdentity.warmCream
                                    .withValues(alpha: 0.32),
                            borderRadius: BorderRadius.circular(99),
                          ),
                        );
                      }),
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: _next,
                      style: FilledButton.styleFrom(
                        backgroundColor: BrandIdentity.burnishedGold,
                        foregroundColor: BrandIdentity.midnightIndigo,
                      ),
                      icon: Icon(
                        _isLastSlide
                            ? Icons.check_rounded
                            : Icons.arrow_forward_rounded,
                        size: 18,
                      ),
                      label: Text(_isLastSlide ? 'Get Started' : 'Next'),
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

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.artwork,
    required this.factLabel,
  });

  final String eyebrow;
  final String title;
  final String description;
  final OnboardingArtworkType artwork;
  final String factLabel;
}
