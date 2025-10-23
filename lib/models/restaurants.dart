import 'package:flutter/widgets.dart';
import 'package:fullstackapp/models/food.dart';

class Restaurant extends ChangeNotifier {
  final List<Food> _menu = [

    //burger
    Food(
      name: 'cheecy burger',
     description: 'cheese burger steamed with hot chilli peaper and lemon silces , vegetables , onion ,garlic',
      imagepath: 'images/burger/bur1.jpg',
       price: '3.5', 
      category: FoodCategory.burgers, 
      availableAddons: [
        Addon(name: "cheese", price: 1.5),
        Addon(name: "garlic souse", price: 0.5),
        Addon(name: "pickels", price: 2.5),

      ]),

    Food(
   name: 'cheecy burger',
  description: 'cheese burger steamed with hot chilli peaper and lemon silces , vegetables , onion ,garlic',
   imagepath: 'images/burger/bur3.jpg',
    price: '3.5', 
   category: FoodCategory.burgers, 
   availableAddons: [
     Addon(name: "cheese", price: 1.5),
     Addon(name: "garlic souse", price: 0.5),
     Addon(name: "pickels", price: 2.5),
   ]),
    Food(
   name: 'cheecy burger',
  description: 'cheese burger steamed with hot chilli peaper and lemon silces , vegetables , onion ,garlic',
   imagepath: 'images/burger/bur4.jpg',
    price: '3.5', 
   category: FoodCategory.burgers, 
   availableAddons: [
     Addon(name: "cheese", price: 1.5),
     Addon(name: "garlic souse", price: 0.5),
     Addon(name: "pickels", price: 2.5),
   ]),
    Food(
   name: 'cheecy burger',
  description: 'cheese burger steamed with hot chilli peaper and lemon silces , vegetables , onion ,garlic',
   imagepath: 'images/burger/bur5.jpg',
    price: '3.5', 
   category: FoodCategory.burgers, 
   availableAddons: [
     Addon(name: "cheese", price: 1.5),
     Addon(name: "garlic souse", price: 0.5),
     Addon(name: "pickels", price: 2.5),
   ]),

   //salads
    Food(
   name: 'Greek Salad',
  description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
   imagepath: 'images/salads/salad1.jpg',
    price: '3.5', 
   category: FoodCategory.salads, 
   availableAddons: [
     Addon(name: "onion", price: 1.5),
     Addon(name: "garlic souse", price: 0.5),
     Addon(name: "pickels", price: 2.5),
   ]),
     Food(
 name: 'Greek Salad',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/salads/salad2.jpg',
  price: '3.5', 
 category: FoodCategory.salads, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),
   Food(
 name: 'Greek Salad',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/salads/salad3.jpg',
  price: '3.5', 
 category: FoodCategory.salads, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),
   Food(
 name: 'Greek Salad',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/salads/salad4.jpg',
  price: '3.5', 
 category: FoodCategory.salads, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),
   Food(
 name: 'Greek Salad',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/salads/salad5.jpg',
  price: '3.5', 
 category: FoodCategory.salads, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),

 //sides 
   Food(
 name: 'Potatos ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/sides/sid1.jpg',
  price: '3.5', 
 category: FoodCategory.sides, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),
    Food(
 name: 'Potatos ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/sides/sid2.jpg',
  price: '3.5', 
 category: FoodCategory.sides, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),
    Food(
 name: 'Potatos ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/sides/sid3.jpg',
  price: '3.5', 
 category: FoodCategory.sides, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),
    Food(
 name: 'Potatos ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/sides/sid4.jpg',
  price: '3.5', 
 category: FoodCategory.sides, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),
    Food(
 name: 'Potatos ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/sides/sid5.jpg',
  price: '3.5', 
 category: FoodCategory.sides, 
 availableAddons: [
   Addon(name: "onion", price: 1.5),
   Addon(name: "garlic souse", price: 0.5),
   Addon(name: "pickels", price: 2.5),
 ]),

 //drinks
    Food(
 name: 'Moheto drink ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/drinks/dr4.jpg',
  price: '3.5', 
 category: FoodCategory.drinks, 
 availableAddons: [
   Addon(name: "ice", price: 1.5),
 ]),
     Food(
 name: 'Moheto drink ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/drinks/dr3.jpg',
  price: '3.5', 
 category: FoodCategory.drinks, 
 availableAddons: [
   Addon(name: "ice", price: 1.5),
 ]),
     Food(
 name: 'Moheto drink ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/drinks/dr4.jpg',
  price: '3.5', 
 category: FoodCategory.drinks, 
 availableAddons: [
   Addon(name: "ice", price: 1.5),
 ]),
     Food(
 name: 'Moheto drink ',
description: 'greek salad with onion , garlic , banana , hot chilli , green mints , cucumber , potato',
 imagepath: 'images/drinks/dr3.jpg',
  price: '3.5', 
 category: FoodCategory.drinks, 
 availableAddons: [
   Addon(name: "ice", price: 1.5),
 ]),
 
 //desserts 
     Food(
 name: 'Choco cake ',
description: 'chocolate cream with coffee beans and honey',
 imagepath: 'images/dessert/desse1.jpg',
  price: '3.5', 
 category: FoodCategory.desserts, 
 availableAddons: [
   Addon(name: "extra choco", price: 1.5),
 ]),
      Food(
 name: 'Choco cake ',
description: 'chocolate cream with coffee beans and honey',
 imagepath: 'images/dessert/desse2.jpg',
  price: '3.5', 
 category: FoodCategory.desserts, 
 availableAddons: [
   Addon(name: "extra choco", price: 1.5),
 ]),
      Food(
 name: 'Choco cake ',
description: 'chocolate cream with coffee beans and honey',
 imagepath: 'images/dessert/desse3.jpg',
  price: '3.5', 
 category: FoodCategory.desserts, 
 availableAddons: [
   Addon(name: "extra choco", price: 1.5),
 ]),
      Food(
 name: 'Choco cake ',
description: 'chocolate cream with coffee beans and honey',
 imagepath: 'images/dessert/desse4.jpg',
  price: '3.5', 
 category: FoodCategory.desserts, 
 availableAddons: [
   Addon(name: "extra choco", price: 1.5),
 ]),
      Food(
 name: 'Choco cake ',
description: 'chocolate cream with coffee beans and honey',
 imagepath: 'images/dessert/desse5.jpg',
  price: '3.5', 
 category: FoodCategory.desserts, 
 availableAddons: [
   Addon(name: "extra choco", price: 1.5),
 ]),
  ];



  List<Food> get menu => _menu;

 List<Food> userCart = [] ;

 List<Food> getMenu () {
  return _menu;
 }

 List<Food> getUserCart () {
  return userCart;
 }

  /// Returns the total price of items in the user's cart.
  /// Note: `Food.price` is stored as a String in this app's model; we parse
  /// it to double here. Addon selections and quantities are not currently
  /// tracked, so this sums only base prices.
  double getCartTotal() {
    double total = 0.0;
    for (final item in userCart) {
      final price = double.tryParse(item.price) ?? 0.0;
      total += price;
    }
    return total;
  }

  //add to cart

  void addToCart(Food food) {
    userCart.add(food);
    notifyListeners();
  }

  //remove from cart
  void removeFromCart (Food food) {
    userCart.remove(food);
    notifyListeners();
  }
 

}