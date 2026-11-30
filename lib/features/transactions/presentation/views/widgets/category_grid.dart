// المسار: lib/features/transactions/presentation/views/widgets/category_grid.dart

import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';
import 'package:hesba/features/transactions/data/models/category_model.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({
    super.key,
    required this.title,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final String title;
  final List<CategoryModel> categories;
  final String? selectedId;
  final ValueChanged<CategoryModel> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final selected = categories
        .where((c) => c.categoryId == selectedId)
        .firstOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: AppTextStyles.caption.copyWith(
                color: colors.textSecondary,
              ),
            ),
            if (selected != null)
              Text(
                selected.title,
                style: AppTextStyles.link.copyWith(color: colors.primary),
              ),
          ],
        ),
        AppGap.vSm,
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            return _CategoryTile(
              category: category,
              selected: category.categoryId == selectedId,
              onTap: () => onSelected(category),
            );
          },
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final CategoryModel category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Semantics(
      button: true,
      selected: selected,
      label: category.title,
      excludeSemantics: true,
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        focusColor: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: Duration(milliseconds: 1),
              width: AppComponentSize.categoryIconCircle,
              height: AppComponentSize.categoryIconCircle,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? colors.primarySoft : colors.card,
                border: Border.all(
                  color: selected ? colors.primary : colors.border,
                  width: AppBorderWidth.thick,
                ),
              ),
              child: ThemedSvgIcon(
                lightIcon: category.imageLight,
                darkIcon: category.imageDark,
                fit: BoxFit.scaleDown,
                color: selected
                    ? context.colors.primary
                    : context.colors.textSecondary,
              ),
            ),
            AppGap.vSm,
            Text(
              category.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: selected
                  ? AppTextStyles.captionMedium.copyWith(
                      color: colors.textPrimary,
                      fontWeight: AppFontWeight.bold,
                    )
                  : AppTextStyles.caption.copyWith(color: colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
