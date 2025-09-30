// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:meenakshitrading/shared/utility/utils.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';

// import 'device_info_helper.dart';

// class DocumentDownloader {
//   final Dio _dio = Dio();

//   /// Generate filename from URL (e.g., challan_123.pdf)
//   String _getFileNameFromUrl(String url) {
//     final uri = Uri.parse(url);
//     final lastSegment = uri.pathSegments.isNotEmpty
//         ? uri.pathSegments.last
//         : "file.pdf";
//     return lastSegment.isEmpty ? "document.pdf" : lastSegment;
//   }

//   /// Resolve target directory with proper API handling
//   Future<Directory?> _resolveDownloadDirectory() async {
//     if (Platform.isAndroid) {
//       // Parse Android SDK version
//       final sdkInt = Platform.isAndroid
//           ? await DeviceInfoHelper.getAndroidSdkInt()
//           : 0;

//       debugLog("Android API - $sdkInt");

//       // ✅ Android 10 (API 29) and below need runtime permission
//       if (sdkInt <= 29) {
//         final status = await Permission.storage.request();
//         if (!status.isGranted) return null;
//       }

//       // ✅ Try public Downloads first (user-visible)
//       final publicDownloads = Directory("/storage/emulated/0/Download");
//       if (publicDownloads.existsSync()) return publicDownloads;

//       // ✅ Fallback → app-specific external directory
//       try {
//         final ext = await getExternalStorageDirectory();
//         if (ext != null) return ext;
//       } catch (_) {}

//       // ✅ Last fallback → app-internal documents (always exists)
//       return await getApplicationDocumentsDirectory();
//     } else if (Platform.isIOS) {
//       // iOS → Documents folder is visible in Files app
//       return await getApplicationDocumentsDirectory();
//     }
//     return null;
//   }

//   /// Download a file (real or mock)
//   ///
//   /// ✅ Mock download (25 sec fake progress)
//   /// final file = await DocumentDownloader().downloadFile(
//   /// url,
//   /// mock: true,
//   /// onProgress: (r, t) => downloadNotifier.updateProgress(r, t),
//   /// );
//   Future<File?> downloadFile(
//     String url, {
//     Function(int, int)? onProgress,
//     bool mock = false,
//   }) async {
//     try {
//       final targetDir = await _resolveDownloadDirectory();
//       if (targetDir == null) {
//         debugLog("❌ No valid directory found for saving");
//         return null;
//       }

//       final fileName = _getFileNameFromUrl(url);
//       final savePath = "${targetDir.path}/$fileName";

//       if (mock) {
//         // ✅ Fake download with progress simulation (~25s total)
//         const total = 100;
//         for (int i = 1; i <= total; i++) {
//           await Future.delayed(const Duration(milliseconds: 500));
//           onProgress?.call(i, total);
//         }
//         final file = File(savePath);
//         await file.writeAsString("This is a mock PDF file.");
//         return file;
//       }

//       await _dio.download(
//         url,
//         savePath,
//         options: Options(
//           responseType: ResponseType.bytes,
//           followRedirects: true,
//           validateStatus: (status) =>
//               status != null && status >= 200 && status < 400,
//           headers: {
//             "User-Agent": "Meenakshi Trading App",
//             "Accept": "application/pdf",
//           },
//         ),
//         onReceiveProgress: (received, total) {
//           onProgress?.call(received, total);
//         },
//       );

//       return File(savePath);
//     } catch (e) {
//       debugLog("Download error: $e");
//       return null;
//     }
//   }
// }
