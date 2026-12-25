import 'package:flutter/foundation.dart';

void handleGlobalApiErrors(int errorCode) {
  if (kDebugMode) {
    print(errorCode);
  }
}
