import 'dart:async';

import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';

class ResendOtpTimer extends StatefulWidget {
   
  const ResendOtpTimer({super.key,});

  @override
  State<ResendOtpTimer> createState() => _ResendOtpTimerState();
}
const int timerSec = 30;
class _ResendOtpTimerState extends State<ResendOtpTimer> {
   int secondsRemaining = timerSec;
  bool enableResend = false;
  late Timer timer;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if(enableResend){
setState(() {
  enableResend =false;
  secondsRemaining=timerSec;});
        }
      },
      child: Text(
         enableResend ?  'Resend':'00:$secondsRemaining',
        style: TextStyles.body4(
          color: AppColors.blue
        ),
      ),
    );
  }
  void resendOtpTimer(){
    timer = Timer.periodic(Duration(seconds: 1), (_) { 
      if(secondsRemaining!=0){
        setState(() {
          secondsRemaining--;

        });
      }else{
        enableResend =true;
      }
    });
  }
  @override
  void initState() {
  super.initState();
    resendOtpTimer();
  }
   @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }
}