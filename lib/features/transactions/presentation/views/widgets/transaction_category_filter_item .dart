import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/Core/widgets/themed_svg_icon.dart';
import 'package:hesba/features/transactions/data/models/category_model.dart';

class TransactionCategoryFilterItem extends StatelessWidget {
  const TransactionCategoryFilterItem({
    super.key,
    required this._categoryModel,
    required this.isSelected,
    required this.onTap,
  });
  final CategoryModel _categoryModel;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        margin: EdgeInsets.all(4.sp),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.primary.withValues(alpha: 0.12)
              : colors.card,
          borderRadius: BorderRadius.circular(AppRadius.sheet),
          border: Border.all(
            color: isSelected ? colors.primary : colors.border,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ThemedSvgIcon(
              lightIcon: _categoryModel.imageLight,
              darkIcon: _categoryModel.imageDark,

              color: isSelected ? colors.primary : colors.textSecondary,
            ),
            AppGap.hSm,
            Text(
              _categoryModel.title,
              style: AppTextStyles.caption.copyWith(
                color: isSelected ? colors.primary : colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
