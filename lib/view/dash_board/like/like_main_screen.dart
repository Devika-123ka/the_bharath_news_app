import 'package:flutter/material.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../core/api_mixin.dart';
import 'like_tab_screen.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';

class AllLikedScreen extends StatelessWidget with BaseContextHelpers{
  const AllLikedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
         title: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              StringConstants.allLiked.t(context),
              style: TextStyles.subtitle(),
            ),
          ),
          automaticallyImplyLeading: false,
      ),
      body:LikeScreen() ,
    );
  }
}