import 'package:flutter/foundation.dart';

void handleRuntimeExceptions(dynamic runtimeException) {
  if (kDebugMode) {
    debugPrint('$runtimeException');
  }
}
