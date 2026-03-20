import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/app_dimens.dart';
import 'package:flutter_app/features/home/domain/entities/home_item.dart';

/// Card widget that renders a single [HomeItem].
class HomeItemCard extends StatelessWidget {
  const HomeItemCard({required this.item, super.key});

  final HomeItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimens.screenPadding,
        vertical: AppDimens.spaceSM,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimens.spaceMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (item.description case final String desc) ...[
              const SizedBox(height: AppDimens.spaceSM),
              Text(
                desc,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
