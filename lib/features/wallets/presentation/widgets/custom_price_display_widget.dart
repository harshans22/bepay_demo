import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomPriceDisplay extends StatelessWidget {
  final bool isVisible;
  final double? balance;
  
  const CustomPriceDisplay({
    super.key, 
    required this.isVisible,
    this.balance,
  });

  @override
  Widget build(BuildContext context) {
     final displayBalance = balance ?? 1450.08;
    String balanceText = displayBalance.toStringAsFixed(2);
    List<String> parts = balanceText.split('.');
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedSwitcher(
          duration: Duration(milliseconds: 300),
          child: RichText(
            key: ValueKey(isVisible),
            text: TextSpan(
              children: [
                TextSpan(
                  text: isVisible ? "1,450" : "••••",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                TextSpan(
                  text: isVisible ? ".08" : "",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.normal,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 4),
        Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              // Show currency selector
            },
            child: AnimatedContainer(
              duration: Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              // decoration: BoxDecoration(
              //   color: Colors.grey[100],
              //   borderRadius: BorderRadius.circular(8),
              // ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "USD",
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  Icon(Icons.arrow_drop_down, color: Colors.grey[600]),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}