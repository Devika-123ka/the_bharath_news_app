import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/string_constants.dart';
import '../../view_model/terms_viewmodel.dart';
import '../widget/faq_component.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import '../widget/appbar_widget.dart';

class FaqScreen extends StatelessWidget with BaseContextHelpers {
  FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final termsViewModel = Provider.of<TermsViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(title: StringConstants.fAQ.t(context)),
      body: Padding(
        padding: const EdgeInsets.only(top: 24),
        child: ListView.builder(
          itemCount: termsViewModel.faqresponsedata?.length ?? 0,
          itemBuilder: (context, index) {
            final data = termsViewModel.faqresponsedata?[index];
            return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: FaqComponent(
                  question:
                      data?.question ?? "",
                  answer: data?.answer ?? "",
                  index: index,
                ));
          },
        ),
      ),
    );
  }
}
