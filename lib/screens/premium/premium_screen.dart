import 'package:flutter/material.dart';
import '../../theme/style.dart';
import '../../widgets/button_container_widget.dart';
import '../main/main_screen.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // like your screenshot
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          return SingleChildScrollView(
            // allows scrolling on small devices
            child: ConstrainedBox(
              // ensure min height = viewport so we can center vertically on tall screens
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: ConstrainedBox(
                    // optional: limit content width for large tablets
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // shrink to content so Center can vertically center it
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Logo + heading
                        const SizedBox(height: 6),
                        Image.asset(
                          'assets/word_app_logo.png',
                          height: 48, // smaller logo to match preview
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          "The best of your\nneighbourhood,\ndelivered for less.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22, // slightly smaller to fit line-breaks like preview
                            fontWeight: FontWeight.w700,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Features list
                        _singlePremiumItemWidget(
                          title: "Save an average of \$4 to 5 per order.",
                          icon: const Icon(Icons.food_bank,
                              color: primaryColorED6E1B, size: 22),
                        ),
                        const SizedBox(height: 10),
                        _singlePremiumItemWidget(
                          title:
                          "Look for FoodPrime logo to find\n1k eligible restaurants.",
                          icon: const Icon(Icons.restaurant,
                              color: primaryColorED6E1B, size: 22),
                        ),
                        const SizedBox(height: 10),
                        _singlePremiumItemWidget(
                          title:
                          "Enjoy zero delivery fees and reduced\nservice fees on order \$12.",
                          icon: const Icon(Icons.shopping_cart,
                              color: primaryColorED6E1B, size: 22),
                        ),
                        const SizedBox(height: 10),
                        _singlePremiumItemWidget(
                          title:
                          "Free 1 month trial, \$9.99 monthly\nafter, easily cancel anything.",
                          icon: const Icon(Icons.calendar_today,
                              color: primaryColorED6E1B, size: 22),
                        ),

                        const SizedBox(height: 22),
                        Divider(color: Colors.grey.shade300, thickness: 1),
                        const SizedBox(height: 18),

                        // Button — make width similar to screenshot and slightly rounded
                        SizedBox(
                          width: double.infinity,
                          child: ButtonContainerWidget(
                            title: "Try FoodPrime free for 1 month",
                            // if your ButtonContainerWidget accepts style props, you can adjust height here
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Skip — centered, small gap below (like preview)
                        GestureDetector(
                          onTap: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => const MainScreen()),
                                  (route) => false,
                            );
                          },
                          child: const Text(
                            "Skip",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Terms smaller, centered
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            text:
                            "By tapping the button, I agree to the Terms and an automatic monthly charge of \$9.99 until I ",
                            style: TextStyle(color: Colors.black87, fontSize: 12),
                            children: [
                              TextSpan(
                                  text: "cancel. ",
                                  style: TextStyle(
                                      color: primaryColorED6E1B,
                                      fontWeight: FontWeight.bold)),
                              TextSpan(
                                text:
                                "Cancel in account prior to any renewal to avoid charges.",
                                style: TextStyle(color: Colors.black87),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  static Widget _singlePremiumItemWidget({
    required Widget icon,
    required String title,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        icon,
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 15, height: 1.35),
          ),
        ),
      ],
    );
  }
}
