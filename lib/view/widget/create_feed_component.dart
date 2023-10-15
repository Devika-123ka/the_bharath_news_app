import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/widget/button.dart';

class CreateFeedComponent extends StatelessWidget with BaseContextHelpers{
   CreateFeedComponent({super.key,
   required this.activecolortrue,
   required this.activecolorfalse,
   required this.activeprimarycolortrue,
   required this.activeprimarycolorfalse,
   required this.inactivecolortrue,
   required this.inactivecolorfalse,
   required this.inactiveprimarycolortrue,
   required this.inactiveprimarycolorfalse,
   required this.activebuttononpressed,
   required this.inactivebuttononpressed});
   final Color activecolortrue;
   final Color activecolorfalse;
   final Color activeprimarycolortrue;
   final Color activeprimarycolorfalse;
    final Color inactivecolortrue;
   final Color inactivecolorfalse;
   final Color inactiveprimarycolortrue;
   final Color inactiveprimarycolorfalse;
  final Function()activebuttononpressed;
  final Function()inactivebuttononpressed;
   final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
   valueListenable: selecteButtonNotifier,
              builder: (context, value, child){
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20,),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                       Button(
                     width: (getSize(context).width * 0.4+10),
                    buttonHeight: (getSize(context).height * 0.03+10),
                    text: StringConstants.active.t(context),
                    btnTxtColor:value==0? activecolortrue:activecolorfalse,
                    primary: value == 0
                      ? activeprimarycolortrue
                       :activeprimarycolorfalse,
                       borderRadius: BorderRadius.circular(30),
                         onPressed:activebuttononpressed
                              ),
                              addHorizontal(5),
                              Button(
                                width: (getSize(context).width * 0.4+10),
                                buttonHeight:( getSize(context).height * 0.03+10),
                                fontSize: 16,
                                text: StringConstants.inActive.t(context),
                                btnTxtColor:value==1? inactivecolortrue:inactivecolorfalse,
                                primary: value == 1
                                    ? inactiveprimarycolortrue
                                    : inactiveprimarycolorfalse,
                                borderRadius: BorderRadius.circular(30),
                                onPressed:inactivebuttononpressed
                              ),
                    ],
                   
                    ),
                  ),
             
                ],
               ),
            );}
 );
  }
}