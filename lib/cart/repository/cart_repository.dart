import '../../database/app_database.dart';
import '../model/cart_item.dart';

class CartRepository {
  Future<List<CartItem>> getCartItems() async {
    final db = await AppDatabase.instance.database;
    final maps = await db.query('cart');

    return maps.map((e) => CartItem.fromMap(e)).toList();
  }

  Future<void> updateQuantity(int id, int quantity) async {
    final db = await AppDatabase.instance.database;

    await db.update(
      'cart',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteItem(int id) async {
    final db = await AppDatabase.instance.database;

    await db.delete(
      'cart',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}