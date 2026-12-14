import 'package:flutter/material.dart';
import '../cart.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _checkout() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CheckoutScreen()),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Кошик')),
      body: cart.items.isEmpty
          ? const Center(
              child: Text('Кошик порожній', style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return Dismissible(
                  key: ValueKey(item.product.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.delete, color: Colors.red),
                  ),
                  onDismissed: (_) => setState(() => cart.remove(item)),
                  child: Semantics(
                    label: '${item.product.name}, ${item.quantity} штук, сума ${item.sum} гривень. Свайпніть ліворуч для видалення',
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: item.product.color,
                          backgroundImage: AssetImage(item.product.image),
                        ),
                        title: Text(item.product.name),
                        subtitle: Text(
                          '${item.quantity} × ${item.product.price} грн',
                        ),
                        trailing: Text(
                          '${item.sum} грн',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: textTheme.titleLarge,
                          children: [
                            const TextSpan(text: 'Разом: '),
                            TextSpan(
                              text: '${cart.total} грн',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Semantics(
                      label: 'Перейти до оформлення замовлення на суму ${cart.total} гривень',
                      button: true,
                      child: ElevatedButton(
                        onPressed: _checkout,
                        child: const Text('Оформити'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
