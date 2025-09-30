import 'package:flutter_riverpod/flutter_riverpod.dart';

final downloadNotifierProvider =
    StateNotifierProvider<DownloadNotifier, DownloadState>(
      (ref) => DownloadNotifier(),
    );

/// State for download progress
class DownloadState {
  final int received;
  final int total;
  final bool isCompleted;

  const DownloadState({
    this.received = 0,
    this.total = 0,
    this.isCompleted = false,
  });

  double get progress =>
      total > 0 ? received / total : 0; // 0 → 1 progress value
}

/// Notifier to manage download progress
class DownloadNotifier extends StateNotifier<DownloadState> {
  DownloadNotifier() : super(const DownloadState());

  void updateProgress(int received, int total) {
    state = DownloadState(received: received, total: total, isCompleted: false);
  }

  void complete() {
    state = const DownloadState(isCompleted: true);
  }

  void reset() {
    state = const DownloadState();
  }
}
