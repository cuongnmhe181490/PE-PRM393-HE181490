import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/cart_item.dart';
import '../repository/cart_repository.dart';

class CartState {
  final List<CartItem> items;
  final bool isLoading;

  const CartState({
    this.items = const [],
    this.isLoading = false,
  });

  double get subtotal =>
      items.fold(0, (sum, item) => sum + (item.originalPrice * item.quantity));

  double get total =>
      items.fold(0, (sum, item) => sum + (item.salePrice * item.quantity));

  double get discount => subtotal - total;

  int get totalItems =>
      items.fold(0, (sum, item) => sum + item.quantity);

  CartState copyWith({
    List<CartItem>? items,
    bool? isLoading,
  }) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepository();
});

final cartViewModelProvider =
StateNotifierProvider<CartViewModel, CartState>((ref) {
  final repository = ref.read(cartRepositoryProvider);
  return CartViewModel(repository);
});

class CartViewModel extends StateNotifier<CartState> {
  final CartRepository repository;

  CartViewModel(this.repository) : super(const CartState());

  Future<void> loadCart() async {
    state = state.copyWith(isLoading: true);
    final items = await repository.getCartItems();
    state = state.copyWith(items: items, isLoading: false);
  }

  Future<void> increaseQuantity(CartItem item) async {
    final newQuantity = item.quantity + 1;
    await repository.updateQuantity(item.id, newQuantity);
    await loadCart();
  }

  Future<void> decreaseQuantity(CartItem item) async {
    if (item.quantity <= 1) return;
    final newQuantity = item.quantity - 1;
    await repository.updateQuantity(item.id, newQuantity);
    await loadCart();
  }

  Future<void> removeItem(int id) async {
    await repository.deleteItem(id);
    await loadCart();
  }
}