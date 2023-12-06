
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:the_bharat_news_app/view_model/auth_view_model.dart';

class SmsListenerWidget extends StatefulWidget {
  final Widget child;
  const SmsListenerWidget({super.key, required this.child});

  @override
  State<SmsListenerWidget> createState() => _SmsListenerWidgetState();
}

class _SmsListenerWidgetState extends State<SmsListenerWidget> {
   bool isSmsAutofillInitialized = false;

  @override
  void initState() {
    super.initState();
    _initSmsAutofill();
  }
  _initSmsAutofill() async {
    if (!isSmsAutofillInitialized) {
      await SmsAutoFill().listenForCode;
      SmsAutoFill().code.listen((code) {
        Provider.of<AuthViewModel>(context, listen: false).setOtp(code);
      });
      setState(() {
        isSmsAutofillInitialized = true;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}