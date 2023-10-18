import 'package:flutter/material.dart';

import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';

class FeedContent extends StatelessWidget with BaseContextHelpers {
  FeedContent(
      {super.key,
      required this.title,
      required this.derscription,
      required this.news_image,
      required this.feedWriterName});
  final String title;
  final String derscription;
  final String news_image;
  final String feedWriterName;

  // final ValueNotifier<Icon> selecteButtonNotifier = ValueNotifier<Icon>(Icon(
  //   Icons.favorite_outline_outlined,
  //   color: AppColors.black,
  // ));

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          height: getSize(context).height * 0.32,
          child: Image.network(
            news_image,
            fit: BoxFit.fitHeight,
          ),
          decoration: BoxDecoration(
            color: Colors.grey,
          ),
        ),
        addVertical(30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            title,
            style: TextStyles.body2(
                fontWeight: FontWeight.w600, color: AppColors.black),
          ),
        ),
        addVertical(20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            derscription,
            maxLines: 8,
            style: TextStyles.body2(
                fontSize: 16,
                color: AppColors.black,
                fontWeight: FontWeight.w400),
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color.fromRGBO(0, 0, 0, 0.16),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                    child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 1.5),
                  child: Text(
                    StringConstants.postBy.t(context),
                    style: TextStyles.caption2(color: AppColors.border_color),
                    textAlign: TextAlign.center,
                  ),
                )),
              ),
              addHorizontal(10),
              Text(
                feedWriterName,
                style: TextStyles.caption2(color: AppColors.border_color),
              )
            ],
          ),
        ),
        addVertical(10),
      ],
    );
  }
}
