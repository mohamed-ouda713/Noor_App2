import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:noor_app/core/constants/app_strings.dart';
import 'package:noor_app/core/widgets/app_floating_nav_bar.dart';
import 'package:noor_app/core/widgets/app_nav_items.dart';
import 'package:noor_app/core/widgets/custom_app_bar.dart';
import 'package:noor_app/features/tasbeeh/presentation/cubit/tasbeeh_cubit.dart';
import 'package:noor_app/features/tasbeeh/presentation/cubit/tasbeeh_state.dart';
import 'package:noor_app/features/tasbeeh/presentation/widgets/active_dhikr_banner.dart';
import 'package:noor_app/features/tasbeeh/presentation/widgets/reset_tasbeeh_button.dart';
import 'package:noor_app/features/tasbeeh/presentation/widgets/tasbeeh_circle_button.dart';
import 'package:noor_app/features/tasbeeh/presentation/widgets/tasbeeh_counter_display.dart';
import 'package:noor_app/features/tasbeeh/presentation/widgets/tasbeeh_goal_selector.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class TasbeehScreen extends StatelessWidget {
  const TasbeehScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TasbeehCubit(),
      child: const _TasbeehView(),
    );
  }
}

class _TasbeehView extends StatelessWidget {
  const _TasbeehView();

  Future<void> _showCustomTargetDialog(BuildContext context) async {
    final cubit = context.read<TasbeehCubit>();
    final controller = TextEditingController(
      text: cubit.state.target.toString(),
    );

    final result = await showDialog<int>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.tasbeehCustomTarget),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: AppStrings.tasbeehCustomTargetHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(controller.text.trim());
              if (value != null && value > 0) {
                Navigator.pop(dialogContext, value);
              }
            },
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );

    if (result != null) {
      cubit.setTarget(result, isCustom: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasbeehCubit, TasbeehState>(
      builder: (context, state) {
        final cubit = context.read<TasbeehCubit>();

        return Scaffold(
          extendBody: true,
          body: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 24.0,
              ),
              child: Column(
                children: [
                  CustomAppBar(
                    leadingBackgroundColor: AppColors.white,
                    trailingBackgroundColor: AppColors.white,
                    title: AppStrings.tasbeehTitle,
                    titleStyle: AppTextStyles.headlineLarge,
                    subtitle: AppStrings.tasbeehSubtitle,
                    subtitleStyle: AppTextStyles.bodySmall,
                    leadingIcon: Icons.arrow_back,
                    trailingIcon: Icons.settings_outlined,
                  ),
                  const SizedBox(height: 20.0),
                  ActiveDhikrBanner(
                    dhikr: state.currentDhikr,
                    style: AppTextStyles.bodyLarge,
                  ),
                  const SizedBox(height: 20.0),
                  TasbeehCounterDisplay(
                    count: state.count,
                    style: AppTextStyles.displayLarge,
                  ),
                  const SizedBox(height: 20.0),
                  TasbeehCircleButton(
                    dhikr: state.currentDhikr,
                    progress: state.progress,
                    onTap: cubit.increment,
                  ),
                  const SizedBox(height: 16.0),
                  TasbeehGoalSelector(
                    currentCount: state.count,
                    targetCount: state.target,
                    isCustomTarget: state.isCustomTarget,
                    onSelectTarget: (value) => cubit.setTarget(value),
                    onCustomTap: () => _showCustomTargetDialog(context),
                  ),
                  const SizedBox(height: 20.0),
                  ResetTasbeehButton(
                    onPressed: cubit.reset,
                    label: AppStrings.tasbeehReset,
                  ),
                  const SizedBox(height: 84.0),
                ],
              ),
            ),
          ),
          bottomNavigationBar: AppFloatingNavBar(
            items: AppNavItems.defaultItems,
            onItemTap: (index) {},
          ),
        );
      },
    );
  }
}
