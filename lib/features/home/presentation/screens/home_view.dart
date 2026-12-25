import 'package:material_ui/material_ui.dart';
import 'package:noor_app/features/home/presentation/screens/home_body_view.dart';
import 'package:noor_app/theme/app_colors.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const String routeName = '/home';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryAppColor,
      body: SafeArea(top: true, bottom: true, child: HomeBodyView()),
    );
  }
}
