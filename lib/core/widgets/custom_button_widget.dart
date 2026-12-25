import 'package:material_ui/material_ui.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class CustomReadingButton extends StatelessWidget {
  const CustomReadingButton(this.icon, {super.key, required this.title});
  final String title;
  final Widget? icon;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: icon,
        label: Text(title, style: AppTextStyles.continueReadingButton),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff22251F),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}
