import '../core/api_constants.dart';
import '../core/base_api_cilent.dart';
import '../models/response/user_details_res.dart';

class SampleRepository {
  final baseCilent = BaseApiClient();

  Future<UserInfo> userDetails() async {
    final response = await baseCilent.getCall(
      ApiConstants.endPoint,
    );
    return UserInfo.formjson(response);
  }
}
