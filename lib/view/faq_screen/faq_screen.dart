import 'package:flutter/material.dart';
import '../widget/faq_component.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import '../widget/appbar_widget.dart';

class FaqScreen extends StatelessWidget with BaseContextHelpers{
  FaqScreen({super.key});
    
  @override
  Widget build(BuildContext context) {
  return Scaffold(
     backgroundColor: AppColors.app_bgcolor,
    appBar: AppBarWidget(title: 'FAQs'),
    body: Padding(
      padding: const EdgeInsets.only(top: 24),
      child: ListView.builder(
        itemCount: 4,
        itemBuilder: (context, index) {
        return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: FaqComponent(question: 'user need to enter his/her name ?', answer: 'Devika Rani',index: index,)
              );
      },),
    ),
  );
  }
}