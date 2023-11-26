import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../core/api_mixin.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../widget/text_field.dart';

class FeedVideo extends StatelessWidget with BaseContextHelpers {
  final bool? readOnly;
  const FeedVideo({super.key, this.readOnly,required this.linktitle});
  final String linktitle;
  @override
  Widget build(BuildContext context) {
    final addvideoViewmodel = Provider.of<CreateFeedViewModel>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title(linktitle),
        addVertical(8),
        InputTextField(
          controller: addvideoViewmodel.youtubeurl,
          validator:(value) {
                                if (value!.isEmpty) {
                                  return StringConstants.pleaseAddYoutubeURL.t(context);
                                     
                                } 
                                return null;
                              },
          readOnly: readOnly,
          isfilled: true,
          fillcolor: AppColors.white,
          keyboardType: TextInputType.url,
          hintText: 'https://www.youtube.com/videolink',
          contentPadding: EdgeInsets.symmetric(horizontal: 16),
          hintstyle: TextStyles.body2(
              color: AppColors.sub_title_color.withOpacity(0.4)),
          enableBorderColor: AppColors.white,
        ),
      ],
    );
  }

  Widget title(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        text,
        style: TextStyles.body4(),
      ),
    );
  }
}
