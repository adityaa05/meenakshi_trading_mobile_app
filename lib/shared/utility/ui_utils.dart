import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../theme/app_colors.dart';

showLoaderDialog(BuildContext context, var msg) {
  AlertDialog alert = AlertDialog(
    backgroundColor: context.isDarkMode()
        ? AppColors.colorPrimary
        : AppColors.white,
    content: Row(
      children: [
        CircularProgressIndicator(
          color: context.isDarkMode()
              ? AppColors.white
              : AppColors.colorPrimary,
          strokeWidth: 3,
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(msg, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ),
      ],
    ),
  );
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return PopScope(canPop: false, child: alert);
    },
  );
}

showToast(
  message, {
  gravity = ToastGravity.BOTTOM,
  length = Toast.LENGTH_LONG,
  backgroundColor = Colors.black,
  textColor = Colors.white,
  double? textSize,
}) {
  return Fluttertoast.showToast(
    msg: message,
    toastLength: length,
    gravity: gravity,
    timeInSecForIosWeb: 1,
    backgroundColor: backgroundColor,
    textColor: textColor,
    fontSize: textSize ?? 14.0,
  );
}

void removeFocus() {
  FocusManager.instance.primaryFocus?.unfocus();
}
