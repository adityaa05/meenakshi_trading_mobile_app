import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_constants.dart';
import 'custom_container.dart';

///This widget is useful for showing list of items(Label/Value) in the bottom sheet and have onclick functionality to
///change the state of the selected value
class CommonSingleSelectList extends StatelessWidget {
  ///[headerLabel] - Provide this to show the header label on the top center
  final String headerLabel;

  ///[genericList] - To accept any kind of list
  final List<dynamic> genericList;

  ///[listLabel] - Provide a key to find the label name as we are accepting generic list that can have any type of data
  ///
  ///For eg. genericList[index].inputLabel can be used or some other data type could be different so we are sending "inputLabel" as key
  final String listLabel;

  ///[isSelected] - Index of the item which is selected
  final int selectedIndex;

  ///[onClick] - Event handler to select a value
  final Function(int)? onClick;

  final bool isLoading;
  const CommonSingleSelectList({
    super.key,
    required this.headerLabel,
    required this.listLabel,
    required this.genericList,
    this.selectedIndex = -1,
    this.onClick,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    } else {
      if (genericList.isEmpty) {
        return SizedBox(
          height: 200,
          child: Center(
            child: Text(
              AppConstants.noDataText,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        );
      } else {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Text(
              headerLabel,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...List.generate(genericList.length, (index) {
              var data = "N/A";
              switch (listLabel) {
                case "inputLabel":
                  data = genericList[index].inputLabel;
                  break;
                case "name":
                  data = genericList[index].name;
                  break;
                default:
                  data = genericList[index].toString();
              }
              return CustomContainer(
                radius: 0,
                boxShadows: const [],
                onClick: () => onClick!(index),
                color: Colors.transparent,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        data,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                    if (selectedIndex == index)
                      const Icon(
                        Icons.check_rounded,
                        color: AppColors.commonValueColor,
                      ),
                  ],
                ),
              );
            }),
          ],
        );
      }
    }
  }
}
