import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import 'providers/fridge_inventory_provider.dart';
import 'screens/inventory_home_page.dart';

void main() {
  runApp(const FridgeTrackApp());
}

class FridgeTrackApp extends StatelessWidget {
  const FridgeTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FridgeInventoryProvider(),
      child: const CupertinoApp(
        title: 'FridgeTrack',
        debugShowCheckedModeBanner: false,
        home: InventoryHomePage(),
      ),
    );
  }
}
