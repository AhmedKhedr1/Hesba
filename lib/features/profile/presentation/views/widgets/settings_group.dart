import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/features/profile/data/models/settings_item_model.dart';
import 'package:hesba/features/profile/presentation/views/widgets/settings_item.dart';

class SettingsGroup extends StatelessWidget {
  const new({super.key, required this.title, required this.items});
  final String title;
  final List<SettingsItemModel> items;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppGap.vSm,
          Text(
            title,
            style: AppTextStyles.caption.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          AppGap.vSm,
          Column(
            children: List.generate(items.length, (index) {
              final isFirst = index == 0;
              final isLast = index == items.length - 1;
              return SettingsItem(
                settingsItemModel: items[index],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(isFirst ? AppRadius.card : 0),
                  topRight: Radius.circular(isFirst ? AppRadius.card : 0),
                  bottomLeft: Radius.circular(isLast ? AppRadius.card : 0),
                  bottomRight: Radius.circular(isLast ? AppRadius.card : 0),
                ),
                onTap: items[index].onTap,
              );
            }),
          ),
        ],
      ),
    );
  }
}
