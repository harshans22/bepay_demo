import 'package:flutter/material.dart';

class ActionTabBar extends StatelessWidget {
  final List<String> headings;
  final List<IconData> icons;
  final int selectedIndex;
  final void Function(int index)? onTabSelected;

  const ActionTabBar({
    Key? key,
    required this.headings,
    required this.icons,
    this.selectedIndex = 0,
    this.onTabSelected,
  })  : assert(headings.length == icons.length, "Headings and icons length must match"),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(headings.length, (i) {
        final selected = i == selectedIndex;
        return Expanded(
          child: GestureDetector(
            onTap: () => onTabSelected?.call(i),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: selected ? Colors.black : Color(0xFFC0C0C0).withOpacity(0.15),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icons[i],
                    color: selected ? Colors.white : Colors.black,
                    size: 25,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    headings[i],
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

