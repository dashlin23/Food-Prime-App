import 'package:flutter/material.dart';
import '../../../../../../theme/style.dart';
import '../../../../../../widgets/button_container_widget.dart';

class FoodDetailPage extends StatefulWidget {
  final Map<String, String> data;
  const FoodDetailPage({super.key, required this.data});

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      bottomNavigationBar: _bottomWidget(context),
      appBar: AppBar(
        backgroundColor: whiteColor,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Image Section
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  "assets/${widget.data['image']}",
                  width: double.infinity,
                  height: screenHeight * 0.25,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              // ✅ Quantity Selector
              _selectQuantityWidget(),
              SizedBox(height: screenHeight * 0.02),

              // ✅ Title + Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.data['title'] ?? '',
                      style: TextStyle(
                        fontSize: screenHeight * 0.028,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 5),
                      Text(widget.data['rating'] ?? ''),
                    ],
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.01),

              // ✅ Description
              const Text(
                "Chicken breast, french fries, baked potato wedges.",
                style: TextStyle(fontSize: 15),
              ),
              SizedBox(height: screenHeight * 0.02),

              // ✅ Delivery Info (fixed overflow)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.calendar_today,
                      color: primaryColorED6E1B, size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "FREE delivery Sunday, October 23 2.00 PM",
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.015),

              // ✅ Location Info (fixed overflow)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on,
                      color: primaryColorED6E1B, size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Deliver to New York 10001",
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ Quantity Counter Widget
  Widget _selectQuantityWidget() {
    return Center(
      child: Container(
        width: 130,
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: lightGreyColor,
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 3),
              spreadRadius: 1.5,
              blurRadius: 5.5,
              color: Colors.grey[400]!,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(onTap: _decrementQuantity, child: const Icon(Icons.remove_outlined)),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: primaryColorED6E1B,
                borderRadius: BorderRadius.circular(2),
              ),
              child: Center(
                child: Text(
                  "$_quantity",
                  style: const TextStyle(fontSize: 15, color: whiteColor),
                ),
              ),
            ),
            GestureDetector(onTap: _incrementQuantity, child: const Icon(Icons.add)),
          ],
        ),
      ),
    );
  }

  void _incrementQuantity() {
    setState(() => _quantity++);
  }

  void _decrementQuantity() {
    setState(() {
      if (_quantity > 1) _quantity--;
    });
  }

  // ✅ Bottom Widget
  Widget _bottomWidget(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.12,
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(30),
          topLeft: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -2),
            color: Colors.grey[300]!,
            spreadRadius: 1.5,
            blurRadius: 10,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.08,
          vertical: screenHeight * 0.015,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Total \$123",
              style: TextStyle(fontSize: screenHeight * 0.022),
            ),
            ButtonContainerWidget(
              width: screenWidth * 0.35,
              height: screenHeight * 0.05,
              title: "Add to cart",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Item added in cart")),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
