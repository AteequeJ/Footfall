import 'package:ecommerce_footware/core/constants/appTheme.dart';
import 'package:ecommerce_footware/core/utils/button/primaryButton.dart';
import 'package:ecommerce_footware/core/utils/text/customText.dart';
import 'package:ecommerce_footware/features/shoes/data/model/shoes_model.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatefulWidget {
  final Shoe shoe;
  const DetailsScreen({super.key, required this.shoe});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int _selectedSizeIndex = 2;
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Use the images from the global 'products' list to simulate a gallery
    final List<String> galleryImages = products.map((e) => e.image).toList();

    return Scaffold(
      backgroundColor: AppColors.surfaceGrey,
      body: Stack(
        children: [
          // 1. Image Carousel (Background)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.5,
            child: Stack(
              children: [
                PageView.builder(
                  itemCount: galleryImages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentImageIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Image.asset(
                        galleryImages[index],
                        fit: BoxFit.contain,
                      ),
                    );
                  },
                ),
                // Custom AppBar
                Positioned(
                  top: 50,
                  left: 20,
                  right: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const AppText(
                        "Men Shoes",
                        weight: FontWeight.w600,
                        size: 16,
                      ),
                      IconButton(
                        icon: const Icon(Icons.more_horiz, color: Colors.black),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                // Pagination Dots
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      galleryImages.length,
                      (index) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: _buildDot(index == _currentImageIndex),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          DraggableScrollableSheet(
            initialChildSize: 0.5,
            minChildSize: 0.5,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Drag Handle
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText(
                                  widget.shoe.name,
                                  size: 22,
                                  weight: FontWeight.bold,
                                ),
                                AppText(
                                  "\$${widget.shoe.price.toInt()}",
                                  size: 22,
                                  weight: FontWeight.bold,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                AppText(
                                  widget.shoe.category,
                                  color: Colors.grey,
                                ),
                                const Spacer(),
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 18,
                                ),
                                const SizedBox(width: 4),
                                const AppText("5.00", weight: FontWeight.bold),
                              ],
                            ),

                            const SizedBox(height: 24),

                            Row(
                              children: [
                                const AppText(
                                  "Colors",
                                  weight: FontWeight.w600,
                                ),
                                const SizedBox(width: 16),
                                _buildColorOption(
                                  const Color(0xFF6B7262),
                                  true,
                                ),
                                const SizedBox(width: 12),
                                _buildColorOption(Colors.black, false),
                              ],
                            ),

                            const SizedBox(height: 24),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const AppText(
                                  "Select a Size",
                                  weight: FontWeight.w600,
                                ),
                                const AppText(
                                  "view size guide",
                                  size: 12,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: ["38", "39", "40", "41", "42", "43"]
                                    .asMap()
                                    .entries
                                    .map(
                                      (e) => Padding(
                                        padding: const EdgeInsets.only(
                                          right: 12.0,
                                        ),
                                        child: _buildSizeCircle(
                                          e.value,
                                          e.key == _selectedSizeIndex,
                                          e.key,
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),

                            const SizedBox(height: 24),

                            const AppText(
                              "Description",
                              weight: FontWeight.w600,
                            ),
                            const SizedBox(height: 8),
                            AppText(
                              "The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here'.",
                              color: Colors.grey[500]!,
                              size: 13,
                              height: 1.5,
                              maxLines: 10,
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    PrimaryButton(text: "Shop now", onTap: () {}),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      width: isActive ? 8 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.black : Colors.grey[300],
        shape: BoxShape.circle,
        border: isActive ? null : Border.all(color: Colors.grey),
      ),
    );
  }

  Widget _buildColorOption(Color color, bool isSelected) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
        boxShadow: isSelected
            ? [BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 4)]
            : null,
      ),
    );
  }

  Widget _buildSizeCircle(String size, bool isSelected, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSizeIndex = index;
        });
      },
      child: Container(
        width: 45,
        height: 45,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey[400]!,
          ),
        ),
        child: AppText(
          size,
          color: isSelected ? Colors.white : Colors.black,
          weight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}
