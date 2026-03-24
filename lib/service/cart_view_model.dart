import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../model/cart_item.dart';
import '../repository/cart_repository.dart';

part 'cart_view_model.g.dart';

class CartState {
  final List<CartItem> items;
  final bool isLoading;

  const CartState({this.items = const [], this.isLoading = false});

  int get distinctItemCount => items.length;

  int get totalQuantity {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  double get discount {
    return items.fold(
      0,
      (sum, item) => sum + ((item.price - item.salePrice) * item.quantity),
    );
  }

  double get total {
    return items.fold(0, (sum, item) => sum + (item.salePrice * item.quantity));
  }

  CartState copyWith({List<CartItem>? items, bool? isLoading}) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@riverpod
class CartViewModel extends _$CartViewModel {
  CartRepository get _repository => ref.read(cartRepositoryProvider);

  @override
  CartState build() {
    Future(loadCart);
    return const CartState(isLoading: true);
  }

  Future<void> loadCart() async {
    state = state.copyWith(isLoading: true);
    await _repository.seedSampleCartIfEmpty();
    final items = await _repository.getCartItems();
    state = state.copyWith(items: items, isLoading: false);
  }

  Future<void> increaseQty(CartItem item) async {
    await _repository.updateQuantity(item.productId, item.quantity + 1);
    await loadCart();
  }

  Future<void> decreaseQty(CartItem item) async {
    await _repository.updateQuantity(item.productId, item.quantity - 1);
    await loadCart();
  }

  Future<void> removeItem(String productId) async {
    await _repository.deleteItem(productId);
    await loadCart();
  }

  Future<void> checkout() async {
    await _repository.clearCart();
    await loadCart();
  }
}
