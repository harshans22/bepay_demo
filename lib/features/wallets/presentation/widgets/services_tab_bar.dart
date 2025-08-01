import 'package:demo_application/features/wallets/presentation/wallets_page.dart';
import 'package:demo_application/features/wallets/presentation/widgets/animated_feature_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ServicesTabBar extends StatefulWidget {
  const ServicesTabBar({super.key});

  @override
  State<ServicesTabBar> createState() => _ServicesTabBarState();
}

class _ServicesTabBarState extends State<ServicesTabBar>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        HapticFeedback.selectionClick();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TabBar(
          tabAlignment: TabAlignment.start,
          controller: _tabController,
          dividerColor: Colors.transparent,
          isScrollable: true,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 14,
            fontFamily: 'Montserrat',
            color: Colors.black,
             // Add font family explicitly
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            fontFamily: 'Montserrat', // Add font family explicitly
            color: Colors.grey,
          ),
          indicatorColor: Colors.transparent,
          indicator: BoxDecoration(),
          tabs: const [
            Tab(text: "Services"),
            Tab(text: "Assets"),
            Tab(text: "Fiat"),
            Tab(text: "NFT"),
            Tab(text: "Airdrops"),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              AnimatedFeaturesGrid(),
              Center(child: Text('Assets Page')),
              Center(child: Text('Fiat Page')),
              Center(child: Text('NFT Page')),
              Center(child: Text('Airdrops Page')),
            ],
          ),
        ),
      ],
    );
  }
}