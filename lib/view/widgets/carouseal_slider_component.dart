import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class CarousealSliders extends StatefulWidget with BaseContextHelpers{
 const   CarousealSliders ({super.key});

  @override
  State<CarousealSliders> createState() => _CarousealSlidersState();
}

class _CarousealSlidersState extends State<CarousealSliders> {
   List<IntroductionScreenData> introductionScreenlist=[
  
     IntroductionScreenData(title: "Welcome to\n No.1 Bharat News",
                             subtitle: 'VOICE OF BHARAT',
                             description: 'Bharat Ki Aawaz Aap Tak'),
     IntroductionScreenData(title: "Explore more news\n Faster then Tv News",
                             description: 'Deliver your Order around the world\n without hesitation'),
      IntroductionScreenData(title: "Unlimited\n News Short",
                             description: 'Posted Feed will have \nexpiry In 48 hrs.',
                             text: "Get Started"),                        
   ];

   var currentIndex=0;

  @override
  Widget build(BuildContext context) {
  return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
       CarouselSlider(items: introductionScreenlist.map((e) {
           return Container(
            width:MediaQuery.of(context).size.width*0.4,
            height: MediaQuery.of(context).size.height*0.4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color:AppColors.white
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Align(
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                      
                        Text(e.title,textAlign:TextAlign.center, style:const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Color(0xff15294B)),),
                       const  SizedBox(height: 4,),
                      
                        Text(e.subtitle??"",textAlign:TextAlign.center,style:const TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Color(0xff15294B) ),),
                        Text(e.description,textAlign:TextAlign.center,style:const TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color:  Color(0xff15294B)),),
                       const SizedBox(height: 12,),
                        currentIndex==introductionScreenlist.length-1 ?
                         Container(
                        height: 40,
                        width: 160,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color:const Color.fromARGB(255, 101, 15, 15) ,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(e.text??"",style: const TextStyle(color: Colors.white,fontSize: 12),),
                     
                      ): const SizedBox()
                      ],
                    ),
                  ),
                ),
        );
       }).toList(), options: CarouselOptions (
                 
                   height: 300 ,
                   enlargeCenterPage: true,
                    autoPlay: false,
                    aspectRatio: 16 / 9,
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enableInfiniteScroll: false,
                    autoPlayAnimationDuration:const Duration(seconds: 3),
                    viewportFraction: 0.8,
                    reverse: false,
                    onPageChanged: (index, reason) {
                      setState(() {
                      currentIndex=index;
                      });
                      
                       
                    },
                  ),),
                const  SizedBox(height: 18,),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                          for(int i=0;i<introductionScreenlist.length;i++)
                          Container(
                            height: 6,
                            width: 20,
                            margin:const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                                  color: currentIndex==i?AppColors.app_secondary_color:AppColors.app_bgcolor,
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(100)
                 
                            ),
                          )
                      ],
                  ),
                )
           
      ],
    );
  }
}


class IntroductionScreenData {
  final String title;
   final String ?subtitle;
   final String description;
   final  String? text;

  IntroductionScreenData({required this.title, this.subtitle,required this.description, this.text});
  
}