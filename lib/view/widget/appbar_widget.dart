import 'package:flutter/material.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Function()? onTap;
  const AppBarWidget({Key? key, required this.title, this.onTap})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      title: Text(
        title,
        style: TextStyles.subtitle(),
      ),
      leading: InkWell(
          onTap: onTap ??
              () {
                Navigator.pop(context);
              },
          child: Icon(
            Icons.arrow_back,
            color: AppColors.app_text_color,
          )),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
