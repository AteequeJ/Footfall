import 'package:ecommerce_footware/core/utils/button/primaryButton.dart';
import 'package:ecommerce_footware/core/utils/text/customText.dart';
import 'package:ecommerce_footware/features/shoes/presentation/home_screen.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4,
            child: Image.asset(
              "assets/productImages/onboarding.jpg",
              fit: BoxFit.cover,
            ),
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.1),
                  Colors.black.withOpacity(0.8),
                  Colors.black,
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                const AppText(
                  "Where Style\nMeets Comfort",
                  size: 36,
                  weight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.1,
                  align: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AppText(
                  "Join us to celebrate stylish, comfy footwear. Your path to extraordinary style begins here.",
                  size: 14,
                  color: Colors.grey[400]!,
                  height: 1.5,
                  align: TextAlign.center,
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: "Get Started",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
