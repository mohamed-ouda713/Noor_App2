import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:noor_app/core/constants/app_strings.dart';
import 'package:noor_app/features/tasbeeh/presentation/widgets/tasbeeh_inner_circle.dart';
import 'package:noor_app/theme/app_colors.dart';

class TasbeehCircleButton extends StatefulWidget {
  final String dhikr;
  final double progress;
  final VoidCallback onTap;
  final double size;
  final String hintText;
  final Widget? icon;

  const TasbeehCircleButton({
    super.key,
    required this.dhikr,
    required this.onTap,
    this.progress = 0.0,
    this.size = 210,
    this.hintText = AppStrings.tapToTasbeeh,
    this.icon,
  });

  @override
  State<TasbeehCircleButton> createState() => _TasbeehCircleButtonState();
}

class _TasbeehCircleButtonState extends State<TasbeehCircleButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static final Animatable<double> _scaleTween = Tween<double>(
    begin: 1.0,
    end: 0.97,
  ).chain(CurveTween(curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 65),
      reverseDuration: const Duration(milliseconds: 95),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _playTapPulse() async {
    try {
      await _controller.forward(from: 0.0);
      if (mounted) {
        await _controller.reverse();
      }
    } on TickerCanceled {
    }
  }

  void _handleTap() {
    HapticFeedback.lightImpact();
    _playTapPulse();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final double outerSize = widget.size + 44;
    final double glowSize = outerSize + 36;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _controller.drive(_scaleTween),
        child: SizedBox(
          width: glowSize,
          height: glowSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: glowSize,
                height: glowSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.tasbeehOuterGlow.withValues(alpha: 0.50),
                      AppColors.tasbeehOuterGlow.withValues(alpha: 0.16),
                      Colors.transparent,
                    ],
                    stops: const [0.62, 0.88, 1.0],
                  ),
                ),
              ),
              SizedBox(
                width: outerSize,
                height: outerSize,
                child: CircularProgressIndicator(
                  value: widget.progress.clamp(0.0, 1.0),
                  strokeWidth: 3.5,
                  backgroundColor:
                      AppColors.tasbeehProgressTrack.withValues(alpha: 0.45),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.tasbeehProgress,
                  ),
                ),
              ),
              TasbeehInnerCircle(
                size: widget.size,
                dhikr: widget.dhikr,
                hintText: widget.hintText,
                icon: widget.icon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
