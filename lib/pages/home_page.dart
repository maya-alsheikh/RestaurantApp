import 'package:flutter/material.dart';
import 'package:fullstackapp/component/food_tile.dart';
import 'package:fullstackapp/component/my_sliver_app_bar.dart';
import 'package:fullstackapp/component/my_tab_bar.dart';
import 'package:fullstackapp/models/food.dart';
import 'package:fullstackapp/models/restaurants.dart';
import 'package:fullstackapp/pages/login_page.dart';
import 'package:fullstackapp/themes/theme_provider.dart';
import 'package:fullstackapp/pages/profile_page.dart';
import 'package:fullstackapp/services/auth_service.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override

  void initState() {
    super.initState();
     _tabController = TabController(length: FoodCategory.values.length, vsync: this);
  }

 
  void dipose() {
    _tabController.dispose();
    super.dispose();
  }
  // sort out an dreturn a list of food items that belong to a spicific category

  List<Food> _filterMenuByCategory (FoodCategory category , List<Food> fullMenu) {
    return fullMenu.where((food) => food.category == category).toList();
  }

  // return list of food in given category
  
  List<Widget> getFoodInThisCategory(List<Food> fullMenu) {
    return FoodCategory.values.map( (category) {

      // get vategory menu
      List<Food> categoryMenu = _filterMenuByCategory(category, fullMenu);
      return 
      ListView.builder(
        itemCount: categoryMenu.length,
        itemBuilder: (context , index) {
          final food = categoryMenu[index];
          return 
          // get individual food
          FoodTile(food: food, onTap: () {});
        });
    }).toList();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: const Text('Menu', style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfilePage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () async {
                await AuthService().signOut();
                if (!mounted) return;
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginPage()), (route) => false);
              },
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Dark Mood', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Switch(value: Provider.of<ThemeProvider>(context, listen: false).isDarkMood, onChanged: (value) => Provider.of<ThemeProvider>(context, listen: false).toggleTheme()),
                ],
              ),
            ),
          ],
        ),
  ),
  body: NestedScrollView(
       headerSliverBuilder: (context , innerBoxIsScrolled) => [
         MySliverAppBar(
           title: MyTabBar(tabController: _tabController ),
           child: // Lottie.asset('assets/animations/fire.json' , width: 700,height: 300),
           Padding(
             padding: const EdgeInsets.all(20),
             child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              Text('Welcome to our restaurant',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
              Divider(color: Colors.brown),
              Text('we have a great offers for you !! order now',style: TextStyle(fontSize: 18),),
              SizedBox(height: 10,),
              Text('Enjoy your meal',style: TextStyle(fontSize: 18),),
              SizedBox(height: 10),
              Icon(Icons.restaurant_menu_outlined , size: 50,color: Colors.black,),
             ],),
           )
            )
       ] ,

         body:  Consumer<Restaurant>(builder: (context, restaurant, child) => 
                      TabBarView(
              controller: _tabController,
              children: getFoodInThisCategory(restaurant.menu)
           ),)
            










    ));
  }
}