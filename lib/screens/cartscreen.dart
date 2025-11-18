import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pertemuantujuh/models/cart.dart';

class Cartscreen extends StatelessWidget {
  const Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Anda'),
      ),
      body: Consumer<Cart>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return const Center(
              child: Text(
                'Keranjang Kosong',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.items[index];

              return Dismissible(
                key: Key(item.nama + index.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  padding: const EdgeInsets.only(right: 20),
                  alignment: Alignment.centerRight,
                  child: const Icon(Icons.delete, color: Colors.white, size: 28),
                ),
                onDismissed: (direction) {
                  final deletedItem = item;
                  final deletedIndex = index;

                  cart.removeAt(index);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${deletedItem.nama} dihapus"),
                      action: SnackBarAction(
                        label: "UNDO",
                        onPressed: () {
                          cart.insertAt(deletedIndex, deletedItem);
                        },
                      ),
                    ),
                  );
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        item.nama[0].toUpperCase(),
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                    title: Text(item.nama),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
