import 'package:demo_application/common/widgets/feature_grid_item/feature_grid_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AnimatedFeaturesGrid extends StatefulWidget {
  const AnimatedFeaturesGrid({super.key});

  @override
  State<AnimatedFeaturesGrid> createState() => _AnimatedFeaturesGridState();
}

class _AnimatedFeaturesGridState extends State<AnimatedFeaturesGrid>
    with TickerProviderStateMixin {
  late List<AnimationController> _animationControllers;
  late List<Animation<double>> _scaleAnimations;

  final List<FeatureGridItem> items = [
    FeatureGridItem(
      icon: Icons.qr_code_scanner,
      title: 'Scan QR & pay\nvia crypto',
    ),
    FeatureGridItem(icon: Icons.account_balance, title: 'Cashout'),
    FeatureGridItem(icon: Icons.card_giftcard, title: 'Send gift'),
    FeatureGridItem(icon: Icons.currency_bitcoin, title: 'Bitcoin loan'),
    FeatureGridItem(icon: Icons.luggage, title: 'Travel booking'),
    FeatureGridItem(icon: Icons.card_membership, title: 'Gift cards'),
    FeatureGridItem(icon: Icons.savings, title: 'Savings\nAccount'),
    FeatureGridItem(icon: Icons.payment, title: 'Bill\nPayments'),
    FeatureGridItem(icon: Icons.analytics, title: 'Investment\nAnalytics'),
  ];

  @override
  void initState() {
    super.initState();
    _animationControllers = List.generate(
      items.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 150),
        vsync: this,
      ),
    );

    _scaleAnimations =
        _animationControllers.map((controller) {
          return Tween<double>(begin: 1.0, end: 0.95).animate(
            CurvedAnimation(parent: controller, curve: Curves.easeInOut),
          );
        }).toList();
  }

  @override
  void dispose() {
    for (var controller in _animationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onItemTap(int index) {
    HapticFeedback.lightImpact();
    print('Feature ${items[index].title} tapped');

    // Show feature-specific action
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Feature Selected'),
            content: Text('You selected: ${items[index].title}'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('OK'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FeaturesGrid(
      items: List.generate(items.length, (index) {
        return FeatureGridItem(
          icon: items[index].icon,
          title: items[index].title,
          onTap: () => _onItemTap(index),
        );
      }),
    );
  }
}
