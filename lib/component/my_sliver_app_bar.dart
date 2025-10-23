import 'package:flutter/material.dart';
import 'package:fullstackapp/pages/cart_page.dart';

class MySliverAppBar extends StatelessWidget {
  final Widget child;
  final Widget title;
  const MySliverAppBar({super.key , required this.child , required this.title});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 350,
      collapsedHeight: 120,
      floating: false,
      pinned: true,
      actions: [
        IconButton(onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => CartPage()));}, icon: Icon(Icons.shopping_cart))
      ],
      backgroundColor: Theme.of(context).colorScheme.secondary,
      title: Text('Maya Restaurant'),
      flexibleSpace: 
      FlexibleSpaceBar(
        title: title,
        background: child,
        expandedTitleScale: 1,
        centerTitle: true,
      ),
 

    );
  }
}