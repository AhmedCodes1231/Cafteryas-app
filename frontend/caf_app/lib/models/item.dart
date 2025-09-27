class Item {
  int? id;
  String name;
  int categoryId;
  double price;
  int stock;

  Item({this.id, required this.name, required this.categoryId, required this.price, required this.stock});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      name: json['name'],
      categoryId: json['category_id'],
      price: double.parse(json['price'].toString()),
      stock: json['stock'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category_id': categoryId,
      'price': price,
      'stock': stock,
    };
  }
}
