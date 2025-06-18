import 'dart:async';

import 'package:Fate/utils/logger.dart';

class TaskQueue {
  final List<Future Function()> _taskQueue = [];
  bool _isProcessing = false;

  // Add task to the queue
  void addTask(Future Function() task) {
    _taskQueue.add(task);
    _processQueue();
  }

  // Process tasks sequentially
  Future<void> _processQueue() async {
    if (_isProcessing || _taskQueue.isEmpty) return;
    _isProcessing = true;

    while (_taskQueue.isNotEmpty) {
      final currentTask = _taskQueue.removeAt(0);
      try {
        await currentTask(); // Await task completion
        Logger.logInfo("Task Completed");
      } catch (e) {
        Logger.logError('Error processing task: $e');
      }
    }

    _isProcessing = false;
  }
}
