import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meenakshitrading/core/presentation/models/brand_data.dart';
import 'package:meenakshitrading/core/presentation/models/category_data.dart';
import 'package:meenakshitrading/core/presentation/models/material_data.dart';
import 'package:meenakshitrading/core/presentation/models/sub_category_data.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_container.dart';
import 'package:meenakshitrading/shared/widgets/custom_image_view.dart';
import 'package:meenakshitrading/shared/widgets/ripple_widget.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_text_styles.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../domain/providers/product_providers.dart';
import '../models/filter_option.dart';

// ignore: constant_identifier_names
enum FilterSectionKey { Category, SubCategory, Brand, Material, Stock, Premium }

class ProductFilterPage extends ConsumerStatefulWidget {
  const ProductFilterPage({super.key});

  @override
  ConsumerState<ProductFilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends ConsumerState<ProductFilterPage> {
  // staged local copies (so Cancel doesn't change global state)
  late List<FilterOption<CategoryData>> stagedCategories;
  late List<FilterOption<SubCategoryData>> stagedSubCategories;
  late List<FilterOption<BrandData>> stagedBrands;
  late List<FilterOption<MaterialData>> stagedMaterials;
  late List<FilterOption<String>> stagedStock;
  late FilterOption<int> stagedPremium;

  // left side list
  final List<Map<String, dynamic>> sections = const [
    {'key': FilterSectionKey.Category, 'label': 'Category'},
    {'key': FilterSectionKey.SubCategory, 'label': 'Sub Category'},
    {'key': FilterSectionKey.Brand, 'label': 'Brand'},
    {'key': FilterSectionKey.Material, 'label': 'Materials'},
    {'key': FilterSectionKey.Stock, 'label': 'Stock Status'},
    {'key': FilterSectionKey.Premium, 'label': 'Premium'},
  ];

  FilterSectionKey selectedSection = FilterSectionKey.Category;

  @override
  void initState() {
    super.initState();
    final notifier = ref.read(productSearchProvider);

    // copy current notifier selections into local staged lists
    stagedCategories = notifier.categories.map((e) => e.copyWith()).toList();
    stagedSubCategories = notifier.subCategories
        .map((e) => e.copyWith())
        .toList();
    stagedBrands = notifier.brands.map((e) => e.copyWith()).toList();
    stagedMaterials = notifier.materials.map((e) => e.copyWith()).toList();
    stagedStock = notifier.stockStatus.map((e) => e.copyWith()).toList();
    stagedPremium = notifier.premiumOption.copyWith();
  }

  void _resetFilter() {
    setState(() {
      stagedCategories = stagedCategories
          .map((e) => e.copyWith(selected: false))
          .toList();
      stagedSubCategories = stagedSubCategories
          .map((e) => e.copyWith(selected: false))
          .toList();
      stagedBrands = stagedBrands
          .map((e) => e.copyWith(selected: false))
          .toList();
      stagedMaterials = stagedMaterials
          .map((e) => e.copyWith(selected: false))
          .toList();
      stagedStock = stagedStock
          .map((e) => e.copyWith(selected: false))
          .toList();
      stagedPremium = const FilterOption<int>(
        value: 0,
        label: 'Standard',
        selected: true,
      );
    });

    _apply();
  }

  void _apply() {
    final notifier = ref.read(productSearchProvider);

    // prepare lists of selected ids / values
    final selectedCategoryIds = stagedCategories
        .where((e) => e.selected)
        .map((e) => e.value.categoryId)
        .whereType<int>()
        .toList();
    final selectedSubCategoryIds = stagedSubCategories
        .where((e) => e.selected)
        .map((e) => e.value.fkCategoryId)
        .whereType<int>()
        .toList();
    final selectedBrandIds = stagedBrands
        .where((e) => e.selected)
        .map((e) => e.value.brandId)
        .whereType<int>()
        .toList();
    final selectedMaterialIds = stagedMaterials
        .where((e) => e.selected)
        .map((e) => e.value.materialId)
        .whereType<int>()
        .toList();
    final selectedStocks = stagedStock
        .where((e) => e.selected)
        .map((e) => e.value)
        .toList();

    // call the bulk setters we added
    notifier.setSelectedCategoriesByIds(selectedCategoryIds);
    notifier.setSubSelectedCategoriesByIds(selectedSubCategoryIds);
    notifier.setSelectedBrandsByIds(selectedBrandIds);
    notifier.setSelectedMaterialByIds(selectedMaterialIds);
    notifier.setSelectedStockStatus(selectedStocks);
    notifier.setPremium(stagedPremium);

    // trigger search with new filters
    notifier.applyFilters();

    Navigator.of(context).pop();
  }

  Widget _buildLeftMenu() {
    return SizedBox(
      width: 120,
      child: ListView.separated(
        itemCount: sections.length,
        separatorBuilder: (_, __) => const SizedBox(height: 6),
        itemBuilder: (_, idx) {
          final s = sections[idx];
          final key = s['key'] as FilterSectionKey;
          final label = s['label'] as String;
          final isSelected = selectedSection == key;

          return Ripple(
            onTap: () => setState(() => selectedSection = key),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.white : Colors.transparent,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                border: isSelected
                    ? Border.all(
                        color: AppColors.colorPrimary.withValues(alpha: 0.20),
                      )
                    : null,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: isSelected
                            ? AppColors.colorPrimary
                            : AppColors.grey700,
                      ),
                    ),
                  ),
                  // show count beside when appropriate
                  if (key == FilterSectionKey.Category)
                    Badge.count(
                      count: stagedCategories.where((e) => e.selected).length,
                    ),

                  if (key == FilterSectionKey.SubCategory)
                    Badge.count(
                      count: stagedSubCategories
                          .where((e) => e.selected)
                          .length,
                    ),

                  if (key == FilterSectionKey.Brand)
                    Badge.count(
                      count: stagedBrands.where((e) => e.selected).length,
                    ),

                  if (key == FilterSectionKey.Material)
                    Badge.count(
                      count: stagedMaterials.where((e) => e.selected).length,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOptionRow({
    required Widget leading,
    required String label,
    required bool selected,
    required int count,
    required VoidCallback onTap,
  }) {
    return Ripple(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: AppTextStyles.bodyMedium)),
            const SizedBox(width: 8),
            Icon(
              selected ? Icons.check_circle : Icons.circle_outlined,
              color: selected ? AppColors.colorPrimary : AppColors.grey400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRightContent() {
    switch (selectedSection) {
      case FilterSectionKey.Category:
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: stagedCategories.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, idx) {
            final opt = stagedCategories[idx];
            return _buildOptionRow(
              leading: CustomImageView(
                url: opt.value.getCategoryImage,
                width: 32,
                height: 32,
                cornerRadius: 8,
              ),
              label: opt.label,
              selected: opt.selected,
              count: opt.count,
              onTap: () => setState(
                () => stagedCategories[idx] = opt.copyWith(
                  selected: !opt.selected,
                ),
              ),
            );
          },
        );

      case FilterSectionKey.SubCategory:
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: stagedSubCategories.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, idx) {
            final opt = stagedSubCategories[idx];
            return _buildOptionRow(
              leading: _buildPlaceHolder(opt.label),
              label: opt.label,
              selected: opt.selected,
              count: opt.count,
              onTap: () => setState(
                () => stagedSubCategories[idx] = opt.copyWith(
                  selected: !opt.selected,
                ),
              ),
            );
          },
        );

      case FilterSectionKey.Brand:
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: stagedBrands.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, idx) {
            final opt = stagedBrands[idx];
            return _buildOptionRow(
              leading: _buildPlaceHolder(opt.label),

              label: opt.label,
              selected: opt.selected,
              count: opt.count,
              onTap: () => setState(
                () => stagedBrands[idx] = opt.copyWith(selected: !opt.selected),
              ),
            );
          },
        );

      case FilterSectionKey.Material:
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: stagedMaterials.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, idx) {
            final opt = stagedMaterials[idx];
            return _buildOptionRow(
              leading: _buildPlaceHolder(opt.label),

              label: opt.label,
              selected: opt.selected,
              count: opt.count,
              onTap: () => setState(
                () => stagedMaterials[idx] = opt.copyWith(
                  selected: !opt.selected,
                ),
              ),
            );
          },
        );

      case FilterSectionKey.Stock:
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: stagedStock.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, idx) {
            final opt = stagedStock[idx];
            return _buildOptionRow(
              leading: const Icon(
                Icons.inventory_2_outlined,
                size: 20,
                color: AppColors.grey500,
              ),
              label: opt.label,
              selected: opt.selected,
              count: opt.count,
              onTap: () => setState(
                () => stagedStock[idx] = opt.copyWith(selected: !opt.selected),
              ),
            );
          },
        );

      case FilterSectionKey.Premium:
        // simple single select ( Premium / Standard)
        final options = [
          FilterOption<int>(
            value: 0,
            label: 'Standard',
            selected: stagedPremium.selected && stagedPremium.value == 0,
          ),
          FilterOption<int>(
            value: 1,
            label: 'Premium',
            selected: stagedPremium.selected && stagedPremium.value == 1,
          ),
        ];
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: options.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, idx) {
            final opt = options[idx];
            return _buildOptionRow(
              leading: Icon(
                opt.value == 1 ? Icons.star : Icons.label_outline,
                color: AppColors.grey600,
              ),
              label: opt.label,
              selected: opt.selected,
              count: 0,
              onTap: () {
                setState(() {
                  stagedPremium = FilterOption<int>(
                    value: opt.value,
                    label: opt.label,
                    selected: true,
                  );
                });
              },
            );
          },
        );
    }
  }

  _buildPlaceHolder(String? label) {
    return CustomContainer(
      horizontalPadding: 5,
      verticalPadding: 5,
      radius: 8,
      color: AppColors.grey200,
      boxShadows: const [],
      child: Text(label.getInitials(), style: AppTextStyles.labelMedium),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomAppBar(
            title: "Filters",
            onBackPressed: () {
              GoRouter.of(context).pop();
            },
            actionsList: [
              TextButton(
                onPressed: _resetFilter,
                child: Text(
                  'RESET',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.errorColor,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Row(
              children: [
                _buildLeftMenu(),
                const SizedBox(width: 12),
                // right panel expanded
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: _buildRightContent(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
        color: AppColors.white,
        child: Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'CLOSE',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: PrimaryButton(
                btnText: 'APPLY',
                onPressed: _apply,
                height: 48,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
