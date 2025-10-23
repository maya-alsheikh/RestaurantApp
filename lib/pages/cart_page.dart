import 'package:flutter/material.dart';
import 'package:fullstackapp/models/restaurants.dart';
import 'package:fullstackapp/pages/payment_page.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  @override
  Widget build(BuildContext context) {
    return Consumer<Restaurant>(
      builder: (context , restaurant , child) =>
     Scaffold(
      appBar: AppBar(
        title: Text('Your Cart'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: restaurant.getUserCart().length,
              itemBuilder: (context, index) {
                final foodItem = restaurant.getUserCart()[index];
                return ListTile(
                  leading: Image.asset(foodItem.imagepath, width: 50, height: 50, fit: BoxFit.cover),
                  trailing: IconButton(
                    onPressed: () => Provider.of<Restaurant>(context, listen: false).removeFromCart(foodItem),
                    icon: const Icon(Icons.cancel),
                  ),
                  title: Text(foodItem.name),
                  subtitle: Text('\$${foodItem.price}'),
                );
              },
            ),
          ),

          // Total and checkout
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total:', style: Theme.of(context).textTheme.titleLarge),
                Text('\$${restaurant.getCartTotal().toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
               //   ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Checkout not implemented')));
               Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentPage()));
                },
                child: const Text('Checkout'),
              ),
            ),
          ),
        ],
      ),
     
 
    ));
  }
}