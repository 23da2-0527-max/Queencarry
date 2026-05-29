import 'package:flutter/material.dart';
import '../cart_manager.dart';
import '../screens/home_screen.dart';
import '../screens/browse_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/profile_screen.dart';

class QueenCarryBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const QueenCarryBottomNavBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navIcon(context, Icons.home, 0),
          _navIcon(context, Icons.search, 1),
          _navIcon(context, Icons.shopping_cart_outlined, 2),
          _navIcon(context, Icons.person_outline, 3),
        ],
      ),
    );
  }

  Widget _navIcon(BuildContext context, IconData icon, int index) {
    final bool isSelected = currentIndex == index;
    final bool isCart = icon == Icons.shopping_cart_outlined;

    return GestureDetector(
      onTap: () {
        if (currentIndex == index) return;

        if (index == 0) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
            (route) => false,
          );
        } else if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const BrowseScreen()),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen()),
          );
        } else if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          );
        }
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFFD4A017) : Colors.white54,
            size: 26,
          ),
          if (isCart)
            Positioned(
              right: -8,
              top: -8,
              child: AnimatedBuilder(
                animation: CartManager(),
                builder: (context, child) {
                  final count = CartManager().itemCount;
                  if (count == 0) return const SizedBox.shrink();
                  return Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$count',
                      style: const TextStyle(
                        color: Color(0xFFE91E8C),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
