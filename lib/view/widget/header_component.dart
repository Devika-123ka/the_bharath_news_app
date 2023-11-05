import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../view_model/dash_board_viewmodel.dart';

class HeaderComponent extends StatelessWidget with BaseContextHelpers {
 
  const HeaderComponent({super.key});

  @override
  Widget build(BuildContext context) {
     final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Container(
 
       child: Padding(
         padding: const EdgeInsets.all(8.0),
         child: Row(
          children: [
         Padding(
           padding: const EdgeInsets.only(top: 10,bottom: 10),
           child: CircleAvatar(
            radius: 20,
            child: ClipOval(child: 
            Image.network(_dashBoardViewModel.currentFeed?.user?.profileImage??"",fit: BoxFit.cover,width: double.infinity,)),
           ),
         ),
        addHorizontal(8),
         Text(_dashBoardViewModel.currentFeed?.user?.displayName??"",style: TextStyles.body3(fontWeight: FontWeight.w400,color: AppColors.error_message_color),),
         Spacer(),
         Icon(Icons.search,color: AppColors.white,),
             PopupMenuButton(
          color: AppColors.white,
          itemBuilder:(BuildContext context) => <PopupMenuEntry>[
            PopupMenuItem(child: Text("Change State",style: TextStyles.body2(color: AppColors.menutextcolor),)),
             PopupMenuItem(child: Text("Refresh Page",style: TextStyles.body2(color: AppColors.menutextcolor),)),
         
             ])
          ],
             ),
       ),
    );
  }
}