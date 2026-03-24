import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../service/cart_view_model.dart';

class AppBottomNavBar extends ConsumerWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final distinctItemCount = ref.watch(
      cartViewModelProvider.select((state) => state.distinctItemCount),
    );

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.inventory_2_outlined),
          label: 'ProductDetail',
        ),
        BottomNavigationBarItem(
          icon: Badge(
            isLabelVisible: distinctItemCount > 0,
            label: Text('$distinctItemCount'),
            child: const Icon(Icons.shopping_cart_outlined),
          ),
          label: 'Cart',
        ),
      ],
    );
  }
}
