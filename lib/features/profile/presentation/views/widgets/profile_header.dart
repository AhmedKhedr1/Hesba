// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/app_colors_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';

class Profile_Header extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          AppGap.vXl,
          // image
          Container(
            width: 88.w,
            height: 88.h,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(AppAssets.userImage, fit: BoxFit.cover),
          ),
          AppGap.vMd,
          Text('أحمد السعدي', style: AppTextStyles.title),
          AppGap.vXs,
          Text(
            'ahmed@gmail.com',
            style: AppTextStyles.body.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          AppGap.vXl,
        ],
      ),
    );
  }
}
