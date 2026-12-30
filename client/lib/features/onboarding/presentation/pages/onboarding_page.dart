import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:axes_client/core/extensions/context_extensions.dart';
import 'package:axes_client/core/extensions/spacing_extensions.dart';
import 'package:axes_client/core/extensions/widget_extensions.dart';
import 'package:axes_client/core/theme/app_colors.dart';
import 'package:axes_client/core/theme/app_tokens.dart';
import 'package:axes_client/core/widgets/cosmic_backdrop.dart';
import 'package:axes_client/core/widgets/glass_surface.dart';
import 'package:axes_client/features/onboarding/presentation/providers/onboarding_provider.dart';

@immutable
class _OnboardingSlideData {
  const _OnboardingSlideData({
    required this.eyebrow,
    required this.headline,
    required this.description,
    required this.ctaLabel,
  });

  final String eyebrow;
  final String headline;
  final String description;
  final String ctaLabel;
}

const List<_OnboardingSlideData> _slides = [
  _OnboardingSlideData(
    eyebrow: 'PLAN EVERY DAY',
    headline: 'Organize events,\ntasks & smart lists',
    description:
        'Keep daily schedules, overdue reminders, and prioritized lists aligned in one calm workspace.',
    ctaLabel: 'GET STARTED',
  ),
  _OnboardingSlideData(
    eyebrow: 'BUILD CONSISTENCY',
    headline: 'Track habits\n& daily streaks',
    description:
        'Check in on morning, afternoon, and evening routines while building visible streak momentum.',
    ctaLabel: 'NEXT',
  ),
  _OnboardingSlideData(
    eyebrow: 'COUNT EVERY MILESTONE',
    headline: 'Never miss\nbig moments',
    description:
        'Follow birthdays, anniversaries, and launch countdowns right inside your calendar feed.',
    ctaLabel: 'CONTINUE',
  ),
];

/// Three-step glassmorphic onboarding flow matching the cosmic wave visual style.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _completing = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    if (_completing) return;
    setState(() => _completing = true);
    await ref.read(onboardingProvider.notifier).completeOnboarding();
    if (!mounted) return;
    context.go('/login');
  }

  void _handleSlideCta(int index) {
    if (index < _slides.length - 1) {
      final duration = MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : AppDurations.slow;
      _pageController.animateToPage(
        index + 1,
        duration: duration,
        curve: Curves.easeOutCubic,
      );
      return;
    }
    _finishOnboarding();
  }

  void _jumpToPage(int index) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppDurations.normal;
    _pageController.animateToPage(
      index,
      duration: duration,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CosmicColors.skyTop,
      body: AnimatedBuilder(
        animation: _pageController,
        builder: (context, child) {
          final progress = _pageController.hasClients
              ? (_pageController.page ?? _currentPage.toDouble())
              : _currentPage.toDouble();
          return CosmicBackdrop(
            pageProgress: progress,
            child: child!,
          );
        },
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _slides.length,
                  onPageChanged: (index) {
                    if (_currentPage != index) {
                      setState(() => _currentPage = index);
                    }
                  },
                  itemBuilder: (context, index) => _OnboardingSlideView(
                    slide: _slides[index],
                    index: index,
                    total: _slides.length,
                    isCompleting: _completing,
                    onCtaPressed: () => _handleSlideCta(index),
                    onDotTapped: _jumpToPage,
                  ),
                ),
              ),
              AppSpacing.md.vBox,
              GlassIconCircleButton(
                icon: Icons.close_rounded,
                semanticLabel: 'Skip onboarding',
                onPressed: _finishOnboarding,
              ),
              AppSpacing.xl.vBox,
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlideView extends StatelessWidget {
  const _OnboardingSlideView({
    required this.slide,
    required this.index,
    required this.total,
    required this.isCompleting,
    required this.onCtaPressed,
    required this.onDotTapped,
  });

  final _OnboardingSlideData slide;
  final int index;
  final int total;
  final bool isCompleting;
  final VoidCallback onCtaPressed;
  final ValueChanged<int> onDotTapped;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final topClearance = (constraints.maxHeight * 0.16).clamp(
          AppSpacing.lg,
          128.0,
        );
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  (constraints.maxHeight - AppSpacing.xl).clamp(0.0, 2000.0),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                topClearance.vBox,
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.onboardingCardMaxWidth,
                  ),
                  child: GlassCard(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      AppSpacing.xxl,
                      AppSpacing.xl,
                      AppSpacing.xl,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          slide.eyebrow,
                          style: context.text.labelSmall?.copyWith(
                            color: CosmicColors.textMuted,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.5,
                          ),
                        ),
                        AppSpacing.md.vBox,
                        CosmicGradientText(
                          slide.headline,
                          style: context.text.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                          ),
                        ),
                        AppSpacing.md.vBox,
                        Text(
                          slide.description,
                          style: context.text.bodyMedium?.copyWith(
                            color: CosmicColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        AppSpacing.xxl.vBox,
                        GlassPillButton(
                          label: slide.ctaLabel,
                          uppercase: true,
                          isLoading: isCompleting && index == total - 1,
                          onPressed: onCtaPressed,
                        ).centered(),
                        AppSpacing.xl.vBox,
                        _OnboardingDots(
                          count: total,
                          activeIndex: index,
                          onDotTapped: onDotTapped,
                        ).centered(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OnboardingDots extends StatelessWidget {
  const _OnboardingDots({
    required this.count,
    required this.activeIndex,
    required this.onDotTapped,
  });

  final int count;
  final int activeIndex;
  final ValueChanged<int> onDotTapped;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          Semantics(
            label: 'Page ${i + 1} of $count',
            selected: i == activeIndex,
            button: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              onTap: () => onDotTapped(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.xs,
                ),
                child: AnimatedContainer(
                  duration: AppDurations.normal,
                  curve: Curves.easeOutCubic,
                  width: i == activeIndex ? 16 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == activeIndex
                        ? CosmicColors.textPrimary
                        : CosmicColors.glassBorderLight,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
