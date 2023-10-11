import 'package:flutter/material.dart';
import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';

class feedSubContent extends StatelessWidget with BaseContextHelpers {
  const feedSubContent({super.key, required this.SubContent});
  final String SubContent;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: AppColors.white,
        height: getSize(context).height * 0.25,
        width: getSize(context).width * 0.92,
        child: Column(
          children: [
            Text(
              SubContent,
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.black), 
            )
          ],
        ),
      ),
    );
  }
}
