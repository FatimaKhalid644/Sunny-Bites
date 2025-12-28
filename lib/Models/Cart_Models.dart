import 'fruit_model.dart';

class CartItem {
  final Fruit fruit;
  int qty;

  CartItem({required this.fruit, this.qty = 1});

  Map<String, dynamic> toMap() => {
    'name': fruit.name,
    'price': fruit.price,
    'image': fruit.image,
    'qty': qty,
  };
}
