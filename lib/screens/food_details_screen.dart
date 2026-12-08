import 'package:flutter/material.dart';

class FoodDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> food;

  const FoodDetailsScreen({super.key, required this.food});

  @override
  State<FoodDetailsScreen> createState() => _FoodDetailsScreenState();
}

class _FoodDetailsScreenState extends State<FoodDetailsScreen> {
  static const Color primaryColor = Color(0xFFFF6D00);

  int quantity = 1;

  String getImagePath(String name) {
    switch (name.trim().toLowerCase()) {
      case 'chicken burger':
        return 'assets/images/chicken_burger.jpg';

      case 'cheese pizza':
        return 'assets/images/cheese_pizza.jpg';

      case 'chicken fried rice':
        return 'assets/images/chicken_fried_rice.jpg';

      case 'orange juice':
        return 'assets/images/orange_juice.jpg';

      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;

    final String name = food['name']?.toString() ?? 'Food Item';

    final String description =
        food['description']?.toString() ?? 'No description available.';

    final String category = food['category']?.toString() ?? '';

    final double price = double.tryParse(food['price'].toString()) ?? 0;

    final double total = price * quantity;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Food Details'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 220,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: getImagePath(name).isNotEmpty
                  ? Image.asset(
                      getImagePath(name),
                      fit: BoxFit.cover,
                      cacheWidth: 1000,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.restaurant,
                          size: 110,
                          color: primaryColor,
                        );
                      },
                    )
                  : Icon(
                      food['icon'] is IconData
                          ? food['icon'] as IconData
                          : Icons.restaurant,
                      size: 110,
                      color: primaryColor,
                    ),
            ),

            const SizedBox(height: 24),

            Text(
              name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              category,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 12),

            Text(
              'Rs. ${price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 24,
                color: primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Description',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Quantity',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                IconButton(
                  onPressed: quantity > 1
                      ? () {
                          setState(() {
                            quantity--;
                          });
                        }
                      : null,
                  icon: const Icon(Icons.remove_circle_outline, size: 32),
                  color: primaryColor,
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    '$quantity',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: const Icon(Icons.add_circle_outline, size: 32),
                  color: primaryColor,
                ),
              ],
            ),

            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Price',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Rs. ${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context, {...food, 'quantity': quantity});
                },
                icon: const Icon(Icons.shopping_cart),
                label: const Text(
                  'ADD TO CART',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
