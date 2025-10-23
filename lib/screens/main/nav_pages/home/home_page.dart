
import 'package:flutter/material.dart';

import '../../../../theme/style.dart';
import 'home_category/food/food_main_page.dart';
import 'home_category/grocery_and_fruit/grocery_and_fruit_main_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(top: 60, left: 15, right: 15), // ✅ a bit below the top
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _homeCategoryItemWidget(
              context,
              title: "Grocery & Fruits",
              description: "Order fresh vegetables & fruits anytime, anywhere.",
              image: "assets/home_image_1.png",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const GroceryAndFruitMainPage()),
                );
              },
            ),
            const SizedBox(height: 25), // ✅ spacing between both sections
            _homeCategoryItemWidget(
              context,
              title: "Food",
              description:
              "Order from your favorite restaurants and home chefs.",
              image: "assets/home_image_2.png",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FoodMainPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  _homeCategoryItemWidget(
      BuildContext context, {
        required String title,
        required String description,
        required String image,
        VoidCallback? onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        width: double.infinity,
        height: 135, // ✅ consistent height
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 1),
              spreadRadius: 1.5,
              blurRadius: 5.5,
              color: Colors.grey[350]!,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center, // ✅ text vertically centered
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Image.asset(
              image,
              height: 80,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
