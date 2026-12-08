import 'package:flutter/material.dart';

class FoodCard extends StatelessWidget {
  final String name;
  final double price;
  final IconData icon;
  final VoidCallback onTap;

  const FoodCard({
    super.key,
    required this.name,
    required this.price,
    required this.icon,
    required this.onTap,
  });

  static const Color primaryColor = Color(0xFFFF6D00);

  String getImagePath() {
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
    final imagePath = getImagePath();

    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        elevation: 3,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: imagePath.isNotEmpty
                    ? Image.asset(
                        imagePath,
                        fit: BoxFit.cover,
                        cacheWidth: 600,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(icon, size: 50, color: primaryColor);
                        },
                      )
                    : Icon(icon, size: 50, color: primaryColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Rs. ${price.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: primaryColor,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
