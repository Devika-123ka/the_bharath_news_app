import 'package:flutter/material.dart';


alertPopup(BuildContext context,String message){
return showDialog(context: context, builder: (_){
  return AlertDialog(
    title: Text(message),
    
  );
});
}