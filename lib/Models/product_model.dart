class Product {
  String name;
  String description;
  String price;
  int stock;
  int category;

  Product(
      {required this.name, required this.description, required this.price, required this.stock, required this.category});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'],
      description: json['description'],
      price: json['price'],
      stock: int.parse(json['stock'].toString()),
      category: int.parse(json['category'].toString()),
    );
  }
}