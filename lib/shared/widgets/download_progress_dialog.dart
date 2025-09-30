import 'package:flutter/material.dart';
import 'package:meenakshitrading/shared/widgets/percentage_indicator.dart';

class DownloadProgressDialog extends StatelessWidget {
  final int received;
  final int total;

  const DownloadProgressDialog({
    super.key,
    required this.received,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    double progress = total > 0 ? received / total : 0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.file_download, size: 40, color: Colors.blueAccent),
        const SizedBox(height: 12),
        Text(
          "Downloading Challan",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          "Please wait while we save your file.",
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        const SizedBox(height: 20),
        CurvedLinearProgressIndicator(progress: progress),
        const SizedBox(height: 16),
        Text(
          "⚠️ Do not close the app until the download is complete.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            color: Colors.red[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
