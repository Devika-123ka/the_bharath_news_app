import 'package:flutter/material.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';

class ProfileScreen extends StatelessWidget with BaseContextHelpers {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.arrow_back_outlined),
            color: AppColors.app_text_color),
        title: Text(
          "My Profile",
          style: TextStyles.subtitle(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: SingleChildScrollView(
          child: Container(
            width: getSize(context).width * 0.9,
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.app_bgcolor)),
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      margin: EdgeInsets.all(6),
                      width: double.infinity,
                      height: 140,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.app_bgcolor),
                        color: AppColors.profilecolor,
                      ),
                    ),
                    Positioned(
                      bottom: -44,
                      left: 130,
                      child: Center(
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: AppColors.app_bgcolor,
                          //backgroundImage: AssetImage(ImageConstants.camera,)
                          child: Image.asset(ImageConstants.camera),
                        ),
                      ),
                    ),
                    addVertical(20),
                  ],
                ),
                addVertical(60),
                Container(
                  height: getSize(context).height * 0.06,
                  width: getSize(context).width * 0.8,
                  decoration: BoxDecoration(
                      color: AppColors.app_bgcolor,
                      borderRadius: BorderRadius.circular(30)),
                  child: TextFormField(
                    style: TextStyles.body2(),
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      hintText: "*Full Name",
                      hintStyle: TextStyles.body2(
                          color: AppColors.sub_title_color,
                          fontWeight: FontWeight.w400),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          addHorizontal(15),
                          addVertical(6),
                          const Icon(Icons.person_outline_sharp),
                          const VerticalDivider(
                            thickness: 2,
                            color: AppColors.app_bgcolor,
                            endIndent: 6,
                            indent: 6,
                          )
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: AppColors.app_bgcolor),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
                addVertical(20),
                Container(
                  height: getSize(context).height * 0.06,
                  width: getSize(context).width * 0.8,
                  decoration: BoxDecoration(
                      color: AppColors.profilecolor,
                      borderRadius: BorderRadius.circular(30)),
                  child: TextFormField(
                    style: TextStyles.body2(),
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: "9121455612",
                      hintStyle:
                          TextStyles.body2(color: AppColors.app_text_color),
                      suffixIcon: const Icon(
                        Icons.lock_outline,
                        color: AppColors.app_text_color,
                      ),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          addHorizontal(15),
                          addVertical(6),
                          Text(
                            "+91",
                            style: TextStyles.body2(),
                          ),
                          const VerticalDivider(
                            thickness: 2,
                            color: AppColors.app_bgcolor,
                            endIndent: 8,
                            indent: 8,
                          )
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: AppColors.profilecolor),
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
