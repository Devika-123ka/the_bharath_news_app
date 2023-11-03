import 'dart:async';

import 'package:flutter/material.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';

class ResendOtpTimer extends StatefulWidget {
  final Function() onPressed;
  const ResendOtpTimer({super.key, required this.onPressed});

  @override
  State<ResendOtpTimer> createState() => _ResendOtpTimerState();
}

const int timerSec = 60;

class _ResendOtpTimerState extends State<ResendOtpTimer> {
  int secondsRemaining = timerSec;
  bool enableResend = false;
  late Timer timer;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          enableResend ? StringConstants.idintreceivecode.t(context) : '',
          style: TextStyles.body2(),
        ),
        InkWell(
          onTap: () {
            if (enableResend) {
              setState(() {
                enableResend = false;
                secondsRemaining = timerSec;
              });
            }
            widget.onPressed();
          },
          child: Text(
            enableResend
                ? StringConstants.resendCode.t(context)
                : '00:${secondsRemaining.toString().padLeft(2, "0")}',
            style: TextStyles.body4(
                color: AppColors.blue,
                decorationColor: AppColors.blue,
                decoration: enableResend ? TextDecoration.underline : null),
          ),
        ),
      ],
    );
  }

  void resendOtpTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      if (secondsRemaining != 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        setState(() {
          enableResend = true;
        });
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
