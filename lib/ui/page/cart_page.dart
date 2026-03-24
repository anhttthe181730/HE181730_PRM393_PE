import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../service/cart_view_model.dart';
import '../widget/cart_item_card.dart';
import '../widget/cart_summary_section.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartViewModelProvider);
    final cartVm = ref.read(cartViewModelProvider.notifier);
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final crossAxisCount = isLandscape ? 2 : 1;

    return SafeArea(
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Center(
              child: Text(
                'Cart',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: cartState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : cartState.items.isEmpty
                ? const Center(
                    child: Text(
                      'Gio hang trong',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                    children: [
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: isLandscape ? 2.3 : 2.7,
                        ),
                        itemCount: cartState.items.length,
                        itemBuilder: (context, index) {
                          final item = cartState.items[index];
                          return CartItemCard(
                            item: item,
                            onIncrease: () => cartVm.increaseQty(item),
                            onDecrease: () => cartVm.decreaseQty(item),
                            onDelete: () => cartVm.removeItem(item.productId),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      CartSummarySection(
                        subtotal: cartState.subtotal,
                        discount: cartState.discount,
                        total: cartState.total,
                        onCheckout: () => cartVm.checkout(),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
