import 'package:flutter/cupertino.dart';

import '../models/fridge_item.dart';

class InventoryItemCard extends StatelessWidget {
  const InventoryItemCard({super.key, required this.item});

  final FridgeItem item;

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    final textTheme = theme.textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.barBackgroundColor.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: CupertinoColors.systemGrey4, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ItemThumbnail(imagePath: item.imagePath),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: textTheme.textStyle.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Expires ${_formatDate(item.expiryDate)}',
                    style: textTheme.textStyle.copyWith(
                      color: item.isExpired
                          ? CupertinoColors.systemRed
                          : item.isExpiringSoon
                              ? CupertinoColors.systemYellow
                              : CupertinoColors.secondaryLabel,
                    ),
                  ),
                  if (item.notes != null && item.notes!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      item.notes!,
                      style: textTheme.textStyle.copyWith(
                        fontSize: 13,
                        color: CupertinoColors.secondaryLabel,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ItemThumbnail extends StatelessWidget {
  const ItemThumbnail({super.key, this.imagePath});

  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && imagePath!.isNotEmpty;
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey5,
        borderRadius: BorderRadius.circular(10),
        image: hasImage
            ? DecorationImage(
                image: AssetImage(imagePath!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      alignment: Alignment.center,
      child: hasImage
          ? null
          : const Icon(
              CupertinoIcons.photo_camera_solid,
              size: 24,
              color: CupertinoColors.inactiveGray,
            ),
    );
  }
}

class EmptyInventoryState extends StatelessWidget {
  const EmptyInventoryState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CupertinoTheme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            CupertinoIcons.cube_box,
            size: 52,
            color: theme.primaryColor.withOpacity(0.7),
          ),
          const SizedBox(height: 12),
          const Text('Your fridge is empty. Add your first item!'),
        ],
      ),
    );
  }
}

String _formatDate(DateTime date) {
  return '${date.year}-${_pad(date.month)}-${_pad(date.day)}';
}

String _pad(int value) => value.toString().padLeft(2, '0');
