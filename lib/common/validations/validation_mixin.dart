import '../constants/string_constants.dart';

class ValidationMixins {
  String? validateFirstName(value) {
    if (value!.isEmpty) {
      return StringConstants.login;
    }
    return null;
  }

  String? validateLastName(value) {
    if (value!.isEmpty) {
      return StringConstants.login;
    }
    return null;
  } 
  
}
