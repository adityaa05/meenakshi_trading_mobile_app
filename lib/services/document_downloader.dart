import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'device_info_helper.dart';

class DocumentDownloader {
  final Dio _dio = Dio();
  static const _channel = MethodChannel("com.meenakshitrading/native_methods");

  /// Generate filename from URL (e.g., challan_123.pdf)
  String _getFileNameFromUrl(String url) {
    final uri = Uri.parse(url);
    final lastSegment = uri.pathSegments.isNotEmpty
        ? uri.pathSegments.last
        : "file.pdf";
    return lastSegment.isEmpty ? "document.pdf" : lastSegment;
  }

  /// Resolve target directory with proper API handling
  Future<Directory?> _resolveDownloadDirectory() async {
    if (Platform.isAndroid) {
      // Parse Android SDK version
      final sdkInt = Platform.isAndroid
          ? await DeviceInfoHelper.getAndroidSdkInt()
          : 0;

      debugLog("Android API - $sdkInt");

      // ✅ Android 10 (API 29) and below need runtime permission
      if (sdkInt <= 29) {
        final status = await Permission.storage.request();
        if (!status.isGranted) return null;

        // ✅ Try public Downloads first (user-visible)
        final publicDownloads = Directory("/storage/emulated/0/Download");
        if (publicDownloads.existsSync()) return publicDownloads;
      }

      // 👉 Android 11+ → skip returning a dir, let MediaStore handle
      return null;
    } else if (Platform.isIOS) {
      // iOS → Documents folder is visible in Files app
      return await getApplicationDocumentsDirectory();
    }
    return null;
  }

  /// Download a file (real or mock)
  ///
  /// ✅ Mock download (25 sec fake progress)
  /// final file = await DocumentDownloader().downloadFile(
  /// url,
  /// mock: true,
  /// onProgress: (r, t) => downloadNotifier.updateProgress(r, t),
  /// );
  Future<bool> downloadFile(
    String url, {
    Function(int, int)? onProgress,
    bool mock = false,
  }) async {
    try {
      final targetDir = await _resolveDownloadDirectory();

      final fileName = _getFileNameFromUrl(url);

      if (mock) {
        final savePath =
            "${(targetDir ?? await getApplicationDocumentsDirectory()).path}/$fileName";
        // ✅ Fake download with progress simulation (~25s total)
        const total = 100;
        for (int i = 1; i <= total; i++) {
          await Future.delayed(const Duration(milliseconds: 500));
          onProgress?.call(i, total);
        }
        final file = File(savePath);
        await file.writeAsString("This is a mock PDF file.");
        return true;
      }

      if (targetDir != null) {
        // ✅ Legacy Android (≤29) or iOS → save directly to path
        final savePath = "${targetDir.path}/$fileName";
        await _dio.download(
          url,
          savePath,
          options: Options(
            responseType: ResponseType.bytes,
            followRedirects: true,
            validateStatus: (status) =>
                status != null && status >= 200 && status < 400,
            headers: {
              "User-Agent": "Meenakshi Trading App",
              "Accept": "application/pdf",
            },
          ),
          onReceiveProgress: (received, total) {
            onProgress?.call(received, total);
          },
        );
        return true;
      } else {
        // ✅ Android 11+ → use MediaStore
        final response = await _dio.get<List<int>>(
          url,
          options: Options(responseType: ResponseType.bytes),
          onReceiveProgress: (r, t) => onProgress?.call(r, t),
        );

        await _channel.invokeMethod("saveFile", {
          "name": fileName,
          "bytes": response.data,
        });

        return true; // You don’t get a direct path, but file is in Downloads
      }
    } catch (e) {
      debugLog("Download error: $e");
      return false;
    }
  }
}
