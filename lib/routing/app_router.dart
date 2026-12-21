import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:noor_app/features/tasbeeh/presentation/screens/tasbeeh_screen.dart';

import 'route_names.dart';

final appRouter = GoRouter(
  initialLocation: RouteNames.tasbeeh,
  routes: [
    GoRoute(
      path: RouteNames.home,
      name: RouteNames.homeName,
      builder: (context, state) =>
          const FeaturePlaceholder(title: 'الصفحة الرئيسية'),
    ),
    GoRoute(
      path: RouteNames.adhkar,
      name: RouteNames.adhkarName,
      builder: (context, state) => const FeaturePlaceholder(title: 'الأذكار'),
    ),
    GoRoute(
      path: RouteNames.tasbeeh,
      name: RouteNames.tasbeehName,
      builder: (context, state) => const TasbeehScreen(),
    ),
    GoRoute(
      path: RouteNames.quran,
      name: RouteNames.quranName,
      builder: (context, state) =>
          const FeaturePlaceholder(title: 'القرآن الكريم'),
    ),
    GoRoute(
      path: RouteNames.prayerTimes,
      name: RouteNames.prayerTimesName,
      builder: (context, state) =>
          const FeaturePlaceholder(title: 'مواقيت الصلاة'),
    ),
    GoRoute(
      path: RouteNames.qibla,
      name: RouteNames.qiblaName,
      builder: (context, state) => const FeaturePlaceholder(title: 'القبلة'),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    appBar: AppBar(title: const Text('الصفحة غير موجودة')),
    body: const Center(child: Text('تعذر العثور على الصفحة المطلوبة')),
  ),
);

class FeaturePlaceholder extends StatelessWidget {
  const FeaturePlaceholder({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.auto_awesome_outlined, size: 48),
            const SizedBox(height: 16),
            Text(
              '$title قيد التطوير',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
