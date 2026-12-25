import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconContainer extends StatelessWidget {
  const IconContainer({super.key, required this.image});
  final dynamic image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffDDD7C9), width: 1),
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(
        fit: BoxFit.scaleDown,
        image,
        width: 18,
        height: 18,
      ),
    );
  }
}
