import 'reg_exp.dart';

mixin ValidationMixins {
 
  String? validateFirstName(value) {
    if (value!.isEmpty) {
      return "";
    }
    return null;
  }

  String? validateLastName(value) {
    if (value!.isEmpty) {
      return "";
    }
    return null;
  } 
   String? validatePhoneNumber(value) {
    if (value!.isEmpty) {
      return "Please enter phone no";
    } 
    // else if (!phonenovalid(value)) {
    //   return 'Enter vaild number';
    // }
    return null;
  }
  
}
