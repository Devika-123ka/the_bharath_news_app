import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import 'button.dart';

class CarousealSliders extends StatefulWidget with BaseContextHelpers {
  const CarousealSliders({super.key});

  @override
  State<CarousealSliders> createState() => _CarousealSlidersState();
}

class _CarousealSlidersState extends State<CarousealSliders> {
  List<IntroductionScreenData> introductionScreenlist = [
    IntroductionScreenData(
        title: "Welcome to\n No.1 Bharat News",
        subtitle: 'VOICE OF BHARAT',
        description: 'Bharat Ki Aawaz Aap Tak'),
    IntroductionScreenData(
        title: "Explore more news Faster then Tv News",
        description:
            'Deliver your Order around the world without hesitation'),
    IntroductionScreenData(
        title: "Unlimited\n News Short",
        description: 'Posted Feed will have expiry In 48 hrs.',
        text: "Get Started"),
  ];

  var currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CarouselSlider(
          items: introductionScreenlist.map((e) {
            return Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.white),
              child: Align(
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                   
                    Text(
                      e.title,
                      textAlign: TextAlign.center,
                      style: TextStyles.subtitle(fontSize: 30,fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.003,
                    ),
                    Text(
                      e.subtitle ?? "",
                      textAlign: TextAlign.center,
                      style: TextStyles.body2(),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    Text(
                      e.description,
                      textAlign: TextAlign.center,
                      style: TextStyles.body2(fontSize: 18),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    currentIndex == introductionScreenlist.length - 1
                        ? Flexible(
                            flex: 2,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 30),
                              child: InkWell(
                                onTap: () {
                                  context.go(RouteList.preLoginScreen);
                                },
                                child: Button(
                                  buttonWidth:
                                      MediaQuery.of(context).size.width * 0.6,
                                  text: e.text ?? "",
                                  style: TextStyles.body2(
                                      color: AppColors.white, fontSize: 18),
                                ),
                              ),
                            ),
                          )
                        : SizedBox(),
                    SizedBox(
                      height: 15,
                    )
                  ],
                ),
              ),
            );
          }).toList(),
          options: CarouselOptions(
            enlargeCenterPage: true,
            autoPlay: false,
            aspectRatio: 16 / 12,
            autoPlayCurve: Curves.fastOutSlowIn,
            enableInfiniteScroll: true,
            viewportFraction: 0.82,
            reverse: false,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            },
          ),
        ),
        const SizedBox(
          height: 18,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < introductionScreenlist.length; i++)
              Container(
                height: 6,
                width: 24,
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                    color: currentIndex == i
                        ? AppColors.app_secondary_color
                        : AppColors.slidercolor,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(100)),
              )
          ],
        ),
        SizedBox(
          height: 20,
        ),
        InkWell(
            onTap: () {
              context.go(RouteList.preLoginScreen);
            },
            child: Text(
              "Skip",
              style: TextStyles.subtitle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: AppColors.border_color),
            ))
      ],
    );
  }
}

class IntroductionScreenData {
  final String title;
  final String? subtitle;
  final String description;
  final String? text;

  IntroductionScreenData(
      {required this.title,
      this.subtitle,
      required this.description,
      this.text});
}
