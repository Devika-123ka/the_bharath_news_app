import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class PollUserOpinionComponent extends StatelessWidget with BaseContextHelpers{
  const PollUserOpinionComponent({super.key,
  required this.useropinionlogo,
  required this.useropininontext,
  required this.postedtime,
  required this.timeicon});
  final String useropininontext;
  final String useropinionlogo;
  final String timeicon;
  final String postedtime;
  @override
  Widget build(BuildContext context) {
return Row(
  children: [
    Image.asset(
                    useropinionlogo,
                     height: getSize(context).height * 0.02,
                    width: getSize(context).height * 0.02,
                    ),
                    addHorizontal(8),
                    Text(useropininontext),
                    Spacer(),
                     Image.asset(
                    timeicon,
                     height: getSize(context).height * 0.02,
                    width: getSize(context).height * 0.02,
                    ),
                    addHorizontal(8),
                    Text(postedtime),
                   addHorizontal(5),
  ],
);
  }
}