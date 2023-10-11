import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';

class FeedImage extends StatelessWidget with BaseContextHelpers{
  FeedImage({super.key,required this.news_image});
  final String news_image;
   final ValueNotifier<Icon> selecteButtonNotifier = ValueNotifier<Icon>(Icon(Icons.favorite_outline_outlined,color: AppColors.black,));
  @override
  Widget build(BuildContext context) {
  return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: getSize(context).height * 0.35,
          child: Image.asset(
            news_image,
            fit: BoxFit.fill,
          ),
          decoration: BoxDecoration(
            color: AppColors.app_primary_color,
          ),
        ),
        Positioned(
          bottom: -20,
          left: MediaQuery.of(context).size.width*0.8,
          child: Center(
            child: CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.white,
              child: ValueListenableBuilder(
                 valueListenable:selecteButtonNotifier,
                builder: (BuildContext context, dynamic value, Widget? child){
                return  Center(
                    child: InkWell(
                  onTap: () {
                    selecteButtonNotifier.value=Icon(Icons.favorite_outline_outlined,color: AppColors.app_primary_color,);
                  },
                  child: value==Icon(Icons.favorite_outline_outlined,color: AppColors.black,)?
                  Icon(Icons.favorite_outline_outlined,color: AppColors.black,):Icon(Icons.favorite,color: AppColors.app_primary_color,)
                  
                ));}
              ),
            ),
          ),
        ),
      ],
    );
  }
}