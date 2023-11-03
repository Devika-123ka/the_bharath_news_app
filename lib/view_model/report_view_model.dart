import 'package:flutter/material.dart';
import '../models/Entity/report_entity.dart';
import '../utils/loaders.dart';

import '../data/local_storage.dart';
import '../repository/reports_repository.dart';

class ReportViewModel extends ChangeNotifier {
  final Reportrepository = ReportRepository();

  Future<void> reportslist(BuildContext context) async {
    final userId = await LocalStorage.getUserId();
    Loaders.circularShowLoader(context);
    final result = await Reportrepository.reportFeeds(ReportEntity(
      postId: "",
      userId: userId,
      reason: ""
    ));
  }
}
