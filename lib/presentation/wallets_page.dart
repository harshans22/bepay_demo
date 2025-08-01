import 'package:demo_application/common/widgets/action_bar_widget/action_bar_widget.dart';
import 'package:flutter/material.dart';

class WalletsPage extends StatelessWidget {
  const WalletsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 80),
            _buildWalletCard(),
            SizedBox(height: 10),
            Row(
              children: [
                Text("Wallet Balance"),
                SizedBox(width: 5),
                Icon(Icons.remove_red_eye_outlined, color: Color(0xFF6A6A6A)),
              ],
            ),
            CustomPriceDisplay(),
            SizedBox(height: 10,),
            ActionTabBar(
              headings: ['Receive', 'Send', 'Swap', 'Buy'],
              icons: [
                Icons.download, // You can replace with custom icons
                Icons.upload,
                Icons.swap_horiz,
                Icons.credit_card,
              ],
              selectedIndex:
                  0, // Which index is active (0 for "Receive", for example)
              onTabSelected: (index) {
                // Handle your tab selection
                print('Selected tab: $index');
              },
            ),
            Expanded(child: ServicesTabBar()),
          ],
        ),
      ),
    );
  }

  Widget _buildWalletCard() {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0xFFF2F2F9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Color(0xFFE3E3ED), width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            height: 110,
            width: 110,
            decoration: BoxDecoration(
              color: Color(0xFFE3E3ED),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text('Sign up for our free newsletter and stay up-to-date'),
          ),
        ],
      ),
    );
  }
}

class CustomPriceDisplay extends StatelessWidget {
  const CustomPriceDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Amount in RichText
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "1,450",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: ".08",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        // USD Dropdown
        Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: Row(
            children: [
              Text(
                "USD",
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              Icon(Icons.arrow_drop_down, color: Colors.grey[600]),
            ],
          ),
        ),

        // Highlighted box (e.g., for multiplication)
      ],
    );
  }
}

class ServicesTabBar extends StatelessWidget {
  const ServicesTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5, // Number of tabs
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            child: TabBar(
              dividerColor: Colors.transparent,
              isScrollable: true,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 15,
              ),
              indicatorColor: Colors.transparent,
              indicator: UnderlineTabIndicator(borderSide: BorderSide.none),
              tabs: const [
                Tab(text: "Services"),
                Tab(text: "Assets"),
                Tab(text: "Fiat"),
                Tab(text: "NFT"),
                Tab(text: "Airdrops"),
              ],
            ),
          ),
          // TabBarView goes here if you want to show content for each tab
          Expanded(
            child: TabBarView(
              children: [
                Center(child: Text('Services Page')),
                Center(child: Text('Assets Page')),
                Center(child: Text('Fiat Page')),
                Center(child: Text('NFT Page')),
                Center(child: Text('Airdrops Page')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
