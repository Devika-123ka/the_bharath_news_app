import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';

class AdsScreen extends StatelessWidget {
  const AdsScreen({super.key, required this.addImageUrl});
  final String addImageUrl;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: Container(
                height: double.infinity,
                width: double.infinity,
                child: CachedNetworkImage(
                  fit: BoxFit.contain,
                  imageUrl: addImageUrl,
                  placeholder: (context, url) => Center(
                      child: const  CupertinoActivityIndicator(
                          color: AppColors.app_primary_color)),
                  errorWidget: (context, url, error) => new Image.asset(
                    ImageConstants.logo,
                    fit: BoxFit.contain,
                    //width: 0.3,
                    // height: double.infinity,
                  ),
                ),
                decoration: BoxDecoration(
                  color: Colors.grey,
                ),
            )
            //  Container(

            //   child: Image.network(
            //     addImageUrl,
            //     fit: BoxFit.cover,
            //     height: double.infinity,
            //    // width: double.infinity,
            //     alignment: Alignment.center,
            //   ),
            // ),
            ));
  }
}
