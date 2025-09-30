// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:meenakshitrading/core/presentation/models/language_data.dart';
// import 'package:meenakshitrading/main/routes_constant.dart';
// import 'package:meenakshitrading/services/secure_storage_service.dart';
// import 'package:meenakshitrading/shared/theme/app_constants.dart';
// import 'package:meenakshitrading/shared/utility/base_notifier.dart';

// class AppLanguageNotifier extends BaseNotifier {
//   AppLanguageNotifier() {
//     currentLanguageIndex = secureStorage.getInt(
//       AppConstants.savedLanguageIndex,
//     );
//   }
//   List<LanguageData> languages = const [
//     LanguageData(label: "English", locale: "en"),
//     LanguageData(label: "Italian", locale: "it"),
//     LanguageData(label: "French", locale: "fr"),
//     LanguageData(label: "Dutch", locale: "nl"),
//     LanguageData(label: "German", locale: "de"),
//   ];

//   int selectedLanguageIndex = -1;
//   int currentLanguageIndex = 0;

//   setLanguage(int index) {
//     selectedLanguageIndex = index;
//     notifyListeners();
//   }

//   confirm(BuildContext context, {required bool shouldGoBack}) {
//     final index = (selectedLanguageIndex == -1)
//         ? currentLanguageIndex
//         : selectedLanguageIndex;
//     context.setLocale(Locale(languages[index].locale));
//     secureStorage.write(AppConstants.savedLanguageIndex, index);
//     secureStorage.write(AppConstants.isInitialLaunchDone, true);
//     if (shouldGoBack) {
//       GoRouter.of(context).pop();
//     } else {
//       GoRouter.of(context).pushReplacementNamed(RoutesConstant.selectLocaton);
//     }
//   }
// }
