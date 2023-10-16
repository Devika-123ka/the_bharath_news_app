import 'package:flutter/widgets.dart';

import '../repository/feed_repository.dart';

class AuthViewModel with ChangeNotifier {
  final feedRepository= FeedRepository();
  
}