class Food {
  final String name;
  final String description;
  final String imagepath;
  final String price;
  final FoodCategory category;
  List<Addon> availableAddons;
  

  Food({required this.name , required this.description , 
   required this.imagepath , required this.price,
   required this.category , required this.availableAddons});
}



enum FoodCategory {
  burgers,
  salads,
  sides,
  drinks,
  desserts
}


class Addon {
  String name;
  double price;

  Addon({required this.name , required this.price});
}