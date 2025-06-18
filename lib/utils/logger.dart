import 'dart:developer';

class Logger {
  static logSuccess(String msg, {String? name}) {
    log('\x1B[32m$msg\x1B[0m',
        name: name != null ? '\x1B[32m$name\x1B[0m' : "\x1B[32mlogger\x1B[0m");
  }

  static logError(String msg, {String? name}) {
    log('\x1B[31m$msg\x1B[0m',
        name: name != null ? '\x1B[31m$name\x1B[0m' : "\x1B[31mlogger\x1B[0m");
  }

  static logInfo(String msg, {String? name}) {
    log('\x1B[34m$msg\x1B[0m',
        name: name != null ? '\x1B[34m$name\x1B[0m' : "\x1B[34mlogger\x1B[0m");
  }
}
