import 'package:flutter/material.dart';

import '../../../shared/theme/app_colors.dart';

class StockStatusBadge extends StatelessWidget {
  final String? stockStatus;
  const StockStatusBadge({super.key, required this.stockStatus});

  @override
  Widget build(BuildContext context) {
    final inStock = (stockStatus ?? "").toLowerCase().contains("in");
    final color = inStock ? AppColors.successColor : AppColors.errorColor;
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        stockStatus ?? (inStock ? "In Stock" : "Out of Stock"),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 10,
        ),
      ),
    );
  }
}
