import 'package:flutter/material.dart';

/// Reusable data model for each grid item
class FeatureGridItem {
  final IconData icon;
  final String title;
  final VoidCallback? onTap; // Optional tap handler

  FeatureGridItem({
    required this.icon,
    required this.title,
    this.onTap,
  });
}

/// The reusable grid widget
class FeaturesGrid extends StatelessWidget {
  final List<FeatureGridItem> items;
  final int crossAxisCount;

  const FeaturesGrid({
    Key? key,
    required this.items,
    this.crossAxisCount = 3, // 3 columns for a 3x2 grid
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: crossAxisCount,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: items.map((item) {
        return GestureDetector(
          onTap: item.onTap,
          child: Card(
            elevation: 5,
            margin: const EdgeInsets.all(2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 25, color: Colors.black),
                const SizedBox(height: 8),
                Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}