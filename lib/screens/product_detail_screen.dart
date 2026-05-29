import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'browse_screen.dart';
import 'home_screen.dart';
import '../cart_manager.dart';
import '../widgets/bottom_nav_bar.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productName;
  final dynamic price;
  final String image;
  final String? description;

  const ProductDetailScreen({
    super.key,
    required this.productName,
    required this.price,
    required this.image,
    this.description,
  });

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {
  int _selectedNav = 0;
  int _quantity = 1;
  int _currentImage = 0;
  late List<String> images;

  @override
  void initState() {
    super.initState();
    images = [
      widget.image,
      'assets/img/pastel_charm.png',
      'assets/img/chic_pink.png',
      'assets/img/pastel_accents.png',
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Full image top section ──
            Stack(
              children: [
                // Image with bottom curve
                ClipPath(
                  clipper: _BottomCurveClipper(),
                  child: SizedBox(
                    height: 380,
                    width: double.infinity,
                    child: PageView.builder(
                      itemCount: images.length,
                      onPageChanged: (index) => setState(
                          () => _currentImage = index),
                      itemBuilder: (context, index) {
                        return Image.asset(
                          images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Container(
                            color: const Color(0xFF1A1A1A),
                            child: const Icon(
                                Icons.shopping_bag,
                                color: Colors.white24,
                                size: 80),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Back button
                Positioned(
                  top: 48,
                  left: 16,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius:
                            BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ),
              ],
            ),

            // ── Product Info ──
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  20, 8, 20, 16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  // Brand + dots row
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'QueenCarry',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      // Dot indicators
                      Row(
                        children: List.generate(
                            images.length, (index) {
                          return Container(
                            margin: const EdgeInsets.only(
                                left: 5),
                            width: _currentImage == index
                                ? 10
                                : 7,
                            height: _currentImage == index
                                ? 10
                                : 7,
                            decoration: BoxDecoration(
                              color: _currentImage == index
                                  ? const Color(0xFFE91E8C)
                                  : Colors.white38,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Product name
                  Text(
                    widget.productName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Rating
                  Row(
                    children: [
                      ...List.generate(
                        5,
                        (i) => const Icon(Icons.star,
                            color: Color(0xFFE91E8C),
                            size: 18),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '5.0 (340 reviews)',
                        style: TextStyle(
                            color: Colors.white54,
                            fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Price
                  Text(
                    widget.price is int ? "\$${widget.price}" : widget.price.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Description
                  Text(
                    widget.description ?? 'Elegant bags designed for modern queens with style and confidence. Crafted with beauty, comfort, and luxury in every detail.',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Quantity
                  Row(
                    children: [
                      const Text(
                        'Quality  ',
                        style: TextStyle(
                            color: Colors.white54,
                            fontSize: 13),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (_quantity > 1)
                            setState(() => _quantity--);
                        },
                        child: const Text(
                          ' - ',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        ' $_quantity ',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      GestureDetector(
                        onTap: () =>
                            setState(() => _quantity++),
                        child: const Text(
                          ' +',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ADD CART button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        CartManager().addItem(
                          name: widget.productName,
                          price: widget.price.toString(),
                          image: widget.image,
                          quantity: _quantity,
                        );
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: const Color(0xFF1A1A1A),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.check_circle_outline,
                                  color: Color(0xFFE91E8C),
                                  size: 64,
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  'Success!',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${widget.productName} has been added to your cart.',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () => Navigator.pop(context),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFE91E8C),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: const Text(
                                      'Continue Shopping',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFFE91E8C),
                        shape: const StadiumBorder(),
                      ),
                      child: const Text(
                        'ADD CART',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const QueenCarryBottomNavBar(currentIndex: 0),
    );
  }
}

// ── Custom bottom curve clipper ──
class _BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 60);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 20,
      size.width,
      size.height - 60,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(_BottomCurveClipper oldClipper) =>
      false;
}
