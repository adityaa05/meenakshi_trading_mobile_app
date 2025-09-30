import 'dart:developer';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http_parser/http_parser.dart';
import 'package:intl/intl.dart';

import '../theme/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

CustomTransitionPage slideFromRight(Widget child) {
  return CustomTransitionPage(
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeInOut;
      final tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

//Utility function for try catch block to avoid redundant code
typedef FutureFunction<T> = Future<T?> Function();
Future<T?> handleExceptions<T>(FutureFunction<T> function) async {
  try {
    return await function();
  } catch (e, stacktrace) {
    debugLog("Error: $e");
    debugLog("Stacktrace: $stacktrace");
    return null;
  }
}

MediaType detectMediaType(String path) {
  final ext = path.split('.').last.toLowerCase();
  switch (ext) {
    case 'jpg':
    case 'jpeg':
      return MediaType('image', 'jpeg');
    case 'png':
      return MediaType('image', 'png');
    case 'pdf':
      return MediaType('application', 'pdf');
    default:
      return MediaType('application', 'octet-stream'); // safe fallback
  }
}

extension CustomSizedBox on num {
  SizedBox hGap() => SizedBox(height: toDouble());
  SizedBox wGap() => SizedBox(width: toDouble());
}

extension CustomMediaQuery on BuildContext {
  double height() {
    return MediaQuery.of(this).size.height;
  }

  double width() {
    return MediaQuery.of(this).size.width;
  }

  bool isTablet() {
    return MediaQuery.of(this).size.shortestSide > 700;
  }

  bool isDarkMode() {
    return Theme.of(this).brightness == Brightness.dark;
  }

  Color primaryColor() {
    return isDarkMode()
        ? AppColors.primarySwatch.shade200
        : AppColors.colorPrimary;
  }

  Color primaryTextColor() {
    return isDarkMode() ? AppColors.white : AppColors.black;
  }

  Color primaryTextColorLight() {
    return isDarkMode()
        ? AppColors.white
        : AppColors.black.withValues(alpha: .7);
  }

  Color getAdaptiveGrey() {
    return isDarkMode() ? AppColors.grey800 : AppColors.grey200;
  }

  Color getAdaptiveLightGrey() {
    return isDarkMode() ? AppColors.grey200 : AppColors.grey500;
  }
}

String? validateEmail(String? value) {
  if (value.validate() == false) {
    return "Email is required";
  } else if (!value.isValidEmail()) {
    return "Please enter a valid email address";
  }
  return null;
}

extension CustomStringExtension on String? {
  ///Validates if the nullable string after trimming is not empty
  bool validate() {
    return this != null && this?.trim().isNotEmpty == true;
  }

  bool isValidEmail() {
    if (this == null || this!.trim().isEmpty) return false;
    Pattern pattern =
        r"^[a-zA-Z0-9_+\-.]+@[a-zA-Z0-9_\-]+\.[a-zA-Z]{2,}(\.[a-zA-Z]{2,})?$";
    RegExp regex = RegExp(pattern.toString());
    return regex.hasMatch(this!);
  }

  String formatCurrency() {
    if (this == null || this?.trim().isEmpty == true) return "₹0";

    // Attempt to parse the string as a double
    final value = double.tryParse(this ?? "0.0");

    // Return default format if parsing fails
    if (value == null) return "₹0";

    // Determine if the value has decimal places
    final hasDecimal = value % 1 != 0;

    // Set the decimal digits based on the presence of decimal places
    final decimalDigits = hasDecimal ? 2 : 0;

    // Create the currency formatter with the determined decimal digits
    var formatter = NumberFormat.simpleCurrency(
      locale: Platform.localeName,
      name: 'INR',
      decimalDigits: decimalDigits,
    );

    return formatter.format(value);
  }

  /// Capitalizes only the first word of the sentence
  String toTitleCaseFirstWord() {
    if (this == null || this!.trim().isEmpty) return "";
    final trimmed = this!.trim();
    return trimmed[0].toUpperCase() + trimmed.substring(1).toLowerCase();
  }

  /// Capitalizes each word in the sentence
  String toTitleCaseEachWord() {
    if (this == null || this!.trim().isEmpty) return "";
    return this!
        .trim()
        .split(RegExp(r'\s+'))
        .map(
          (word) => word.isEmpty
              ? ""
              : word[0].toUpperCase() + word.substring(1).toLowerCase(),
        )
        .join(" ");
  }

  /// Returns initials: first letter of first and last word,
  /// or first two letters if only one word
  String getInitials() {
    if (this == null || this!.trim().isEmpty) return "";
    final parts = this!
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();

    if (parts.isEmpty) return "";

    if (parts.length == 1) {
      final word = parts.first;
      if (word.length == 1) return word[0].toUpperCase();
      return (word[0] + word[1]).toUpperCase();
    }

    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

extension DateOnlyCompare on DateTime {
  bool isSameDate(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  bool isSameDateTime(DateTime other) {
    return year == other.year &&
        month == other.month &&
        day == other.day &&
        hour == other.hour &&
        minute == other.minute &&
        second == other.second;
  }
}

String getDate(date, {returnFormat = "dd MMM yyyy", String? inputFormat}) {
  try {
    if (date == null) return "N/A";
    if (date is String && date.contains("0000")) return "N/A";

    // Define the input format
    final inputFormatting = DateFormat(inputFormat);

    DateTime dateTime = (inputFormat != null)
        ? inputFormatting.parse(date)
        : date is DateTime
        ? date
        : DateTime.parse(date);

    returnFormat = returnFormat.toString().replaceAll(
      "th",
      getDayOfMonthSuffix(dateTime.day),
    );

    return DateFormat(returnFormat).format(dateTime.toLocal());
  } catch (error) {
    debugPrint(error.toString());
    return date;
  }
}

void openUrl(String url, {var launchMode = LaunchMode.platformDefault}) async {
  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url), mode: launchMode);
  } else {
    debugLog('Could not launch $url');
  }
}

debugLog(data) {
  if (kDebugMode) {
    log("$data");
  }
}

String sprintf(String template, List<Object> arguments) {
  String result = "";
  int argumentsIndex = 0;
  for (int index = 0; index < template.length; index++) {
    if (template.codeUnitAt(index) == 37 /* ascii '%' */ ) {
      index++;

      /// to ignore first char after %
      result += arguments[argumentsIndex++].toString();
    } else {
      result += template.substring(index, index + 1);
    }
  }
  return result;
}

String getDayOfMonthSuffix(int dayNum) {
  if (!(dayNum >= 1 && dayNum <= 31)) {
    throw Exception('Invalid day of month');
  }

  if (dayNum >= 11 && dayNum <= 13) {
    return 'th';
  }

  switch (dayNum % 10) {
    case 1:
      return 'st';
    case 2:
      return 'nd';
    case 3:
      return 'rd';
    default:
      return 'th';
  }
}

bool isSuccess(int statusCode) {
  return statusCode == 200 || statusCode == 201 || statusCode == 202;
}
