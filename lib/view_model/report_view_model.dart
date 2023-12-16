import 'package:flutter/material.dart';
import '../models/Entity/dont_recommended_entity.dart';
import '../models/response/all_news_resp.dart';
import '../models/Entity/report_entity.dart';
import '../utils/loaders.dart';
import '../data/local_storage.dart';
import '../repository/reports_repository.dart';
import '../utils/sucess_alert_dialog.dart';

class ReportViewModel extends ChangeNotifier {
  final Reportrepository = ReportRepository();

  String? postId;

  final ValueNotifier<String> selectedReports = ValueNotifier<String>('');
  List<NewsResponse> response = [];
  Future<void> reportslist(BuildContext context) async {
    final userId = await LocalStorageClass.getUserId();
    Loaders.circularShowLoader(context);
    final result = await Reportrepository.reportFeeds(ReportEntity(
        postId: postId,
        userId: userId,
        reason: "",
        description: "",
        reportType: selectedReports.value));
    print(result);
    Loaders.circularHideLoader(context);
    if (result.status == 200) {
      selectedReports.value = "";
      showSnackBarMessage(context, result.message ?? "");
      Navigator.pop(context);
    } else {
      showSnackBarMessage(context, result.message ?? "");
    }
  }

  Future<void> dontRecomendedNews(BuildContext context, String? postId) async {
    final userId = await LocalStorageClass.getUserId();
    Loaders.circularShowLoader(context);
    final result = await Reportrepository.dontRecommnded(
        DontRecomendedEntity(postId: postId, createdById: userId, reason: ""));
    print(result);
    Loaders.circularHideLoader(context);
    if (result.status == 409) {
      showSnackBarMessage(context, result.message ?? "");
      Navigator.pop(context);
    } else {
      showSnackBarMessage(context, result.message ?? "");
      Navigator.pop(context);
    }
  }
}
