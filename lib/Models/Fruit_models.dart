class Fruit {
  final String name;
  final int price;
  final String image;

  Fruit({required this.name, required this.price, required this.image});

  Map<String, dynamic> toMap() => {
    'name': name,
    'price': price,
    'image': image,
  };
}
