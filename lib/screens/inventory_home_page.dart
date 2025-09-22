import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../providers/fridge_inventory_provider.dart';
import '../widgets/inventory_item_card.dart';

class InventoryHomePage extends StatelessWidget {
  const InventoryHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final inventory = context.watch<FridgeInventoryProvider>();
    final items = inventory.items;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Fridge Inventory'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total items: ${inventory.totalItems}',
                style: CupertinoTheme.of(context)
                    .textTheme
                    .navTitleTextStyle
                    .copyWith(fontSize: 18),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: items.isEmpty
                    ? const EmptyInventoryState()
                    : CupertinoScrollbar(
                        child: ListView.separated(
                          itemCount: items.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return InventoryItemCard(item: item);
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
