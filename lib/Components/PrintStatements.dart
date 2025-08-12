import 'package:flutter/foundation.dart';

class printt {
  // ANSI codes for colors
  static const String ANSI_RESET = '\x1B[0m';
  static const String ANSI_RED = '\x1B[31m';
  static const String ANSI_GREEN = '\x1B[32m';
  static const String ANSI_YELLOW = '\x1B[33m';
  static const String ANSI_BLUE = '\x1B[34m';
  static const String ANSI_PURPLE = '\x1B[35m';
  static const String ANSI_CYAN = '\x1B[36m';
  static const String ANSI_WHITE = '\x1B[37m';

  // Print success message (green)
  static void success(String message) {
    if (kDebugMode) {
      print('${ANSI_GREEN}✅✅$message$ANSI_RESET');
    }
  }

  // Print fail message (red)
  static void error(String message) {
    if (kDebugMode) {
      print('${ANSI_RED}❌❌$message$ANSI_RESET');
    }
  }

  // Print warning message (yellow)
  static void warning(String message) {
    if (kDebugMode) {
      print('${ANSI_YELLOW}☢️☢️$message$ANSI_RESET');
    }
  }

  // Print info message (blue)
  static void info(String message) {
    if (kDebugMode) {
      print('${ANSI_BLUE}╰┈➤──────── $message$ANSI_RESET');
    }
  }

  // Print important message (purple)
  static void important(String message) {
    if (kDebugMode) {
      print('${ANSI_PURPLE}💡 💡 ──────── $message$ANSI_RESET');
    }
  }


  // Print custom message with a specified color
  static void custom(String message, String color) {
    if (kDebugMode) {
      print('$color$message$ANSI_RESET');
    }
  }
}
