import 'package:flutter/material.dart';

import '../../../shared/widgets/custom_container.dart';

class CategoryGridSkeleton extends StatelessWidget {
  const CategoryGridSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      horizontalPadding: 4,
      verticalPadding: 4,
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              height: 10,
              color: Colors.grey.shade300,
            ),
          ),
        ],
      ),
    );
  }
}
