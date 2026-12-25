import 'package:material_ui/material_ui.dart';
import 'package:noor_app/core/widgets/custom_icon_container.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    required this.subTitle,
    required this.image1,
    required this.image2,
    required this.isItCenter,
  });
  final String title;
  final String subTitle;
  final dynamic image1, image2;
  final bool isItCenter;

  @override
  Size get preferredSize => const Size.fromHeight(100);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primaryAppColor,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,

      title: Directionality(
        textDirection: TextDirection.ltr,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Row(
                children: [
                  IconContainer(image: image1),
                  const Spacer(),

                  if (!isItCenter) ...[
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(title, style: AppTextStyles.homeAppBarTitle),
                          Text(
                            subTitle,
                            style: AppTextStyles.dailyInspirationSubtitle,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],

                  IconContainer(image: image2),
                ],
              ),

              if (isItCenter)
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(title, style: AppTextStyles.homeAppBarTitle),
                      Text(
                        subTitle,
                        style: AppTextStyles.dailyInspirationSubtitle,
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
