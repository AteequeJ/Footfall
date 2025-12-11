import 'package:ecommerce_footware/core/utils/text/customText.dart';
import 'package:ecommerce_footware/features/shoes/data/model/shoes_model.dart';
import 'package:ecommerce_footware/features/shoes/presentation/productDetail_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 300,
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(24, 60, 24, 0),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF005DFF),
                            Colors.black,
                            Colors.black,
                          ],
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AppText(
                            "Footwear Elegance\nCollection",
                            size: 28,
                            weight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                          const SizedBox(height: 30),

                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _buildCategoryTab("Men Shoes", true),
                                _buildCategoryTab("Women shoes", false),
                                _buildCategoryTab("Kids Shoes", false),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      margin: const EdgeInsets.only(top: 220),
                      height: 340,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        scrollDirection: Axis.horizontal,
                        itemCount: products.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 20),
                        itemBuilder: (context, index) {
                          return _buildProductCard(context, products[index]);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const AppText(
                        "Latest Shoes",
                        size: 20,
                        weight: FontWeight.bold,
                      ),
                      Row(
                        children: const [
                          AppText("Show all", size: 14),
                          SizedBox(width: 4),
                          Icon(Icons.chevron_right, size: 18),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  height: 100,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    scrollDirection: Axis.horizontal,
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 16),
                    itemBuilder: (_, index) {
                      return Container(
                        width: 100,
                        height: 100,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: products[index].image.startsWith('http')
                            ? Image.network(
                                products[index].image,
                                fit: BoxFit.contain,
                              )
                            : Image.asset(
                                products[index].image,
                                fit: BoxFit.contain,
                              ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),

          Positioned(
            bottom: 30,
            left: 24,
            right: 24,
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.home_filled, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search, color: Colors.white54),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.favorite_border,
                      color: Colors.white54,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.person_outline,
                      color: Colors.white54,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTab(String title, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(right: 32),
      child: AppText(
        title,
        color: isSelected ? Colors.white : const Color(0xFF4A5E78),
        weight: FontWeight.w600,
        size: 16,
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Shoe shoe) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailsScreen(shoe: shoe)),
        );
      },
      child: Container(
        width: 240,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Icon(
                Icons.favorite_border,
                size: 24,
                color: Colors.grey[400],
              ),
            ),
            Expanded(
              child: Center(
                child: Hero(
                  tag: shoe.name,
                  child: shoe.image.startsWith('http')
                      ? Image.network(shoe.image, fit: BoxFit.contain)
                      : Image.asset(shoe.image, fit: BoxFit.contain),
                ),
              ),
            ),
            const SizedBox(height: 20),
            AppText(shoe.name, size: 20, weight: FontWeight.bold),
            const SizedBox(height: 4),
            AppText(shoe.category, size: 14, color: Colors.grey),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  "\$${shoe.price.toInt()}",
                  size: 22,
                  weight: FontWeight.bold,
                ),
                Row(
                  children: [
                    const AppText("Colors", size: 12, color: Colors.grey),
                    const SizedBox(width: 8),
                    _colorDot(const Color(0xFF6B7262)),
                    const SizedBox(width: 4),
                    _colorDot(Colors.black),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorDot(Color color) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
