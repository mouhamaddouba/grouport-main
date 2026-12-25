import 'package:flutter/foundation.dart';

void handleGlobalApiErrors(int errorCode) {
  if (kDebugMode) {
    debugPrint('api error code: $errorCode');
  }
}
