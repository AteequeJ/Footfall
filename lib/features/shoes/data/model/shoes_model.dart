class Shoe {
  final String name;
  final String category;
  final double price;
  final String image;
  final double rating;

  Shoe({
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.rating = 4.8,
  });
}

final List<Shoe> products = [
  Shoe(
    name: "Ultraboost Shoes",
    category: "Men's Running",
    price: 200.00,
    image: "assets/productImages/product1.png",
  ),
  Shoe(
    name: "Calvein kein",
    category: "Men's Casual",
    price: 180.00,
    image: "assets/productImages/product2.jpg",
  ),
  Shoe(
    name: "Nike Air Max",
    category: "Men's Sneakers",
    price: 300.00,
    image: "assets/productImages/product3.jpg",
  ),
];
