import 'package:flutter/material.dart';
import 'package:fullstackapp/component/my_button.dart';
import 'package:fullstackapp/models/food.dart';
import 'package:fullstackapp/models/restaurants.dart';
import 'package:provider/provider.dart';

class FoodPage extends StatefulWidget {
  final Food food;
  const FoodPage({super.key , required this.food});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
   //add item to cart
   void addCart () {
     Provider.of<Restaurant>(context, listen: false).addToCart(widget.food);
   }
  @override
  Widget build(BuildContext context) {
    return Consumer<Restaurant>(
      builder: (context , restaurant , child) =>
    Scaffold(
      body: SingleChildScrollView(child: Column(children: [
        Image.asset(widget.food.imagepath ),
        Padding(
          padding: const EdgeInsets.all(15),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text(widget.food.name ,style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold)),
            SizedBox(height: 10,),
            Text(widget.food.price , style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.inversePrimary),),
            SizedBox(height: 10),
            Text(widget.food.description ,style: TextStyle(fontSize: 15)),
            SizedBox(height: 10,),
            Text('Add-ons',style: TextStyle(fontSize: 16 ,color: Theme.of(context).colorScheme.inversePrimary,fontWeight: FontWeight.bold)),
            SizedBox(height: 20),            
            //adons
            Container(decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.secondary)),
              child: ListView.builder(
                //no scroll , just to display items
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: widget.food.availableAddons.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context , index) {
                   //get individual addon
                   Addon addon = widget.food.availableAddons[index];
                   return CheckboxListTile(
                    title: Text(addon.name ,style: TextStyle(fontSize: 18),),
                    subtitle: Text(addon.price.toString(),style: TextStyle(fontSize: 16, color: Theme.of(context).colorScheme.inversePrimary)),
                    value: false,
                    onChanged: (value) {
                      
                    },
                   );     
                }
                ),
            )
          ],),
        ),
        SizedBox(height: 40),
        // Button
        MyButton(onTap: () => addCart(), text: 'Add to cart'),
       SizedBox(height: 30)   
      ],),),
    ));
  }
}