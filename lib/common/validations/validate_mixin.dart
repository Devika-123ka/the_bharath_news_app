import 'reg_exp.dart';

mixin ValidationMixins {
 
  String? validateFirstName(value) {
    if (value!.isEmpty) {
      return "Please enter your name";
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
     else if (!phonenovalid(value)) {
      return 'Enter vaild number';
     }
    return null;
  }
   String? validateemail(value) {
    if (value!.isEmpty) {
      return "Please enter your email";
    } 
     else if (!checkEmailValidation(value)) {
      return 'Enter vaild email adress';
     }
    return null;
  }
  
}
