
// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hesba/Core/constants/app_assets.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_dimensions.dart';

class SaveTransactionButton extends StatelessWidget {
   new({super.key,required this.onPressed});
void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: AppButtonSize.heightSmall,
        child: TextButton(
          onPressed:onPressed,
          child:
              // isLoading
              //     ? AppLoader()
              // :
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(context.l10n.saveTransaction),
                  AppGap.hSm,
                  SvgPicture.asset(
                    AppAssets.loginArrow,
                    width: AppIconSize.small,
                  ),
                ],
              ),
        ),
      ),
    );
  }
}
