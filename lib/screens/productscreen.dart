import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pertemuantujuh/models/cart.dart';
import 'package:pertemuantujuh/models/product.dart';
import 'package:pertemuantujuh/screens/cartscreen.dart';

class Productscreen extends StatelessWidget {
  const Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product('Buku'),
      Product('Pulpen'),
      Product('Pensil'),
      Product('Penggaris'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Consumer<Cart>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Cartscreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            title: Text(product.nama),
            trailing: IconButton(
              onPressed: () {
                Provider.of<Cart>(context, listen: false).add(product);
              },
              icon: const Icon(Icons.add_shopping_cart),
            ),
          );
        },
      ),
    );
  }
}
