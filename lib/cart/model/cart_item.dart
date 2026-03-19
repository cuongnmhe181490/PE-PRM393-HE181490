class CartItem {
  final int id;
  final String name;
  final String image;
  final double originalPrice;
  final double salePrice;
  final int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.originalPrice,
    required this.salePrice,
    required this.quantity,
  });

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'] as int,
      name: map['name'] as String,
      image: map['image'] as String,
      originalPrice: (map['originalPrice'] as num).toDouble(),
      salePrice: (map['salePrice'] as num).toDouble(),
      quantity: map['quantity'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'originalPrice': originalPrice,
      'salePrice': salePrice,
      'quantity': quantity,
    };
  }

  CartItem copyWith({
    int? id,
    String? name,
    String? image,
    double? originalPrice,
    double? salePrice,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      originalPrice: originalPrice ?? this.originalPrice,
      salePrice: salePrice ?? this.salePrice,
      quantity: quantity ?? this.quantity,
    );
  }
}