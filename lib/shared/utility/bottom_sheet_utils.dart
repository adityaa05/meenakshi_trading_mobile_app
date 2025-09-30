import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../theme/app_colors.dart';
import '../widgets/ripple_widget.dart';

class BottomModalSheet {
  static Future customDraggable(
    BuildContext context,
    Widget Function(ScrollController, WidgetRef ref) child,
  ) async {
    return await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Consumer(
          builder: (_, WidgetRef ref, __) {
            return DraggableScrollableSheet(
              expand: false,
              maxChildSize: 0.95,
              builder: (context, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24.0),
                    ),
                  ),
                  child: Column(
                    children: [
                      8.hGap(),
                      Container(
                        width: 50,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.grey300,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      Expanded(child: child(scrollController, ref)),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  static Future<void> customChild(
    context,
    child, {
    isCancelable = true,
    wrapWithScaffold = false,
    String? headerText,
    VoidCallback? onClose,
  }) async {
    return await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: isCancelable,
      enableDrag: isCancelable,
      builder: (BuildContext context) {
        if (wrapWithScaffold) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: BottomSheetParent(
              isCancelable: isCancelable,
              headerText: headerText,
              child: child,
              onClose: onClose,
            ),
          );
        } else {
          return BottomSheetParent(
            isCancelable: isCancelable,
            headerText: headerText,
            child: child,
            onClose: onClose,
          );
        }
      },
    );
  }

  static void imagePickerOption(
    BuildContext context, {
    required VoidCallback onFileClick,
    required VoidCallback onCameraClick,
  }) {
    customChild(
      context,
      headerText: "Pick Image Using",
      Column(
        children: [
          Ripple(
            onTap: () {
              Navigator.pop(context);
              onCameraClick.call();
            },
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  const Icon(
                    Icons.photo_camera_rounded,
                    color: AppColors.colorPrimary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Take a Photo",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),

          Ripple(
            onTap: () {
              Navigator.pop(context);
              onFileClick.call();
            },
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  const Icon(
                    Icons.file_present_rounded,
                    color: AppColors.colorPrimary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Choose from Files",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class BottomSheetParent extends StatelessWidget {
  final bool isCancelable;
  final String? headerText;
  final Widget child;
  final VoidCallback? onClose;
  const BottomSheetParent({
    super.key,
    required this.isCancelable,
    required this.headerText,
    required this.child,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: PopScope(
        canPop: isCancelable,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(24.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              8.hGap(),
              Container(
                width: 50,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.grey300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              if (headerText != null) const SizedBox(height: 8),
              if (headerText != null) Text(headerText!),
              Flexible(child: SingleChildScrollView(child: child)),
            ],
          ),
        ),
      ),
    );
  }
}
