class Product {
  final String? name;
  final String? description;
  final String? type;
  final double price;
  final String? imageUrl;
  bool isCart;
  int quantity;

  Product({
    this.name,
    this.description,
    this.type,
    this.price = 0,
    this.imageUrl,
    this.isCart = false,
    this.quantity = 0,
  });
}
