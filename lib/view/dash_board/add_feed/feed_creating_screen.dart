import 'package:flutter/material.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../widget/appbar_widget.dart';

class FeedCreatingScreen extends StatelessWidget with BaseContextHelpers{
  const FeedCreatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBarWidget(title: 'All Feeds'),
    body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
           DefaultTabController(
            length: 2,
           initialIndex: 0,
             child: 
                  TabBar(
                    
                    labelColor:AppColors.app_text_color,
                    labelStyle: TextStyles.body3(),
                    tabs:[
                      Tab(text: StringConstants.createdNews.t(context),),
                      Tab(text: StringConstants.createdPolls.t(context),),
                        
                    ],
                    dividerColor: AppColors.app_bgcolor,
                    indicatorColor: AppColors.app_primary_color,indicatorSize: TabBarIndicatorSize.tab,
                   unselectedLabelColor: AppColors.app_text_color.withOpacity(0.6),
                   unselectedLabelStyle: TextStyles.body2(),
                  
                   ), 
         
       ),
        ],
      ),
    ),
  );
  }
}