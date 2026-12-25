import 'package:material_ui/material_ui.dart';

class ProgressBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: const LinearProgressIndicator(
        value: 0.6,
        minHeight: 10,
        backgroundColor: Color(0xffEAE9DF),
        valueColor: AlwaysStoppedAnimation(Color(0xffC4B477)),
      ),
    );
  }
}
