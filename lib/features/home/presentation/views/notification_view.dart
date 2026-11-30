import 'package:flutter/material.dart';
import 'package:hesba/Core/extensions/localization_extension.dart';
import 'package:hesba/Core/themes/app_text_styles.dart';
import 'package:hesba/features/home/presentation/views/widgets/empty_notifications_view.dart';

class NotificationView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        title: Text(context.l10n.notifications, style: AppTextStyles.heading),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Row(children: [Expanded(child: Divider())]),
          Expanded(child: EmptyNotificationsView()),
        ],
      ),
    );
  }
}
