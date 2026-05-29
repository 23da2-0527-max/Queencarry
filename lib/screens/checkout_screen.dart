import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'browse_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import '../cart_manager.dart';
import '../services/order_service.dart';
import '../widgets/bottom_nav_bar.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() =>
      _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedNav = 2;
  int _selectedPayment = 0;
  final QueenCarryOrderService _orderService = QueenCarryOrderService();

  final List<String> paymentMethods = [
    'Cash On Delivery',
    'Credit / Debit Card',
    'Bank Payment',
  ];

  final _fullNameController = TextEditingController();
  final _address1Controller = TextEditingController();
  final _address2Controller = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _address1Controller.dispose();
    _address2Controller.dispose();
    _cityController.dispose();
    _zipController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE91E8C),

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: const Color(0xFFE91E8C),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back,
              color: Colors.white),
        ),
        title: const Text(
          'Check Out screen',
          style: TextStyle(
              color: Colors.white54, fontSize: 14),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Delivery Address ──
            _inputField(
              controller: _fullNameController,
              hint: 'Full Name',
            ),
            const SizedBox(height: 10),
            _inputField(
              controller: _address1Controller,
              hint: 'Address Line 1',
            ),
            const SizedBox(height: 10),

            // Address Line 2
            _inputField(
              controller: _address2Controller,
              hint: 'Address Line 2 (Optional)',
            ),
            const SizedBox(height: 10),

            // City & Zip
            Row(
              children: [
                Expanded(
                  child: _inputField(
                    controller: _cityController,
                    hint: 'City',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _inputField(
                    controller: _zipController,
                    hint: 'Zip code',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _inputField(
              controller: _phoneController,
              hint: 'Phone Number',
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 20),

            // ── Payment Method ──
            const Text(
              'Payment method',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            ...List.generate(paymentMethods.length, (index) {
              final bool isSelected = _selectedPayment == index;

              return GestureDetector(
                onTap: () => setState(() => _selectedPayment = index),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        paymentMethods[index],
                        style:
                            const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.green : Colors.white24,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),

            // ── Order Summary ──
            const Text(
              'Order Total',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            _orderRow('SUB TOTAL', '\$${CartManager().subTotal}'),
            _orderRow('SHIPPING', '\$110'),
            _orderRow('DISCOUNT', '\$40'),
            const Divider(color: Colors.white38),
            _orderRow('Total', '\$${CartManager().subTotal + 110 - 40}',
                isBold: true),

            const SizedBox(height: 20),

            // ── PAY button — green ──
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () async {
                  // ── Validation ──
                  if (_fullNameController.text.isEmpty ||
                      _address1Controller.text.isEmpty ||
                      _cityController.text.isEmpty ||
                      _zipController.text.isEmpty ||
                      _phoneController.text.isEmpty) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        backgroundColor: Colors.black,
                        title: const Text(
                          'Incomplete Details',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                        content: const Text(
                          'Please fill in all required fields (Name, Address, City, Zip, and Phone) before paying.',
                          style: TextStyle(color: Colors.white70),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK',
                                style: TextStyle(color: Color(0xFFE91E8C))),
                          ),
                        ],
                      ),
                    );
                    return;
                  }

                  // ── Place Order in Firebase ──
                  final subTotal = CartManager().subTotal;
                  final total = subTotal + 110 - 40;

                  final result = await _orderService.placeOrder(
                    items: CartManager().items,
                    fullName: _fullNameController.text,
                    address:
                        "${_address1Controller.text} ${_address2Controller.text}",
                    city: _cityController.text,
                    phone: _phoneController.text,
                    paymentMethod: paymentMethods[_selectedPayment],
                    totalAmount: total,
                  );

                  if (result != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: $result")),
                    );
                    return;
                  }

                  // ── Show Success Dialog ──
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
                            Icons.shopping_bag_outlined,
                            color: Color(0xFFE91E8C),
                            size: 64,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Order Placed!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Your order has been placed successfully. Thank you for shopping with QueenCarry!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                CartManager().clearItems();
                                Navigator.pop(context); // Close dialog
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const HomeScreen()),
                                  (route) => false,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFE91E8C),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Back to Home',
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
                  backgroundColor: const Color(0xFF00C853),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'PAY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),

      bottomNavigationBar: const QueenCarryBottomNavBar(currentIndex: 2),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54, fontSize: 13),
        filled: true,
        fillColor: Colors.black,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _orderRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white70,
              fontSize: isBold ? 18 : 12,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              letterSpacing: 1,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: isBold ? 18 : 12,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
