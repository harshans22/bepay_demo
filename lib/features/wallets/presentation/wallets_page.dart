import 'package:demo_application/common/widgets/action_bar_widget/action_bar_widget.dart';
import 'package:demo_application/features/wallets/presentation/bloc/action_tab_bloc.dart';
import 'package:demo_application/features/wallets/presentation/bloc/bloc_state.dart';
import 'package:demo_application/features/wallets/presentation/widgets/custom_price_display_widget.dart';
import 'package:demo_application/features/wallets/presentation/widgets/services_tab_bar.dart';
import 'package:demo_application/features/wallets/presentation/widgets/transaction_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class WalletsPage extends StatefulWidget {
  const WalletsPage({super.key});

  @override
  State<WalletsPage> createState() => _WalletsPageState();
}

class _WalletsPageState extends State<WalletsPage>
    with TickerProviderStateMixin {
  late AnimationController _cardAnimationController;
  late AnimationController _balanceAnimationController;
  late Animation<double> _cardScaleAnimation;
  late Animation<double> _balanceOpacityAnimation;
  bool _isBalanceVisible = true;
  int _selectedActionIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  // Add carousel properties
  final PageController _pageController = PageController();
  int _currentCardIndex = 0;

  // Sample wallet data
  final List<WalletCardData> _wallets = [
    WalletCardData(
      title: 'Main Wallet',
      subtitle: 'Your primary crypto wallet',
      balance: 1450.08,
      color: Color(0xFFF2F2F9),
      borderColor: Color(0xFFE3E3ED),
      icon: Icons.account_balance_wallet,
    ),
    WalletCardData(
      title: 'Savings Wallet',
      subtitle: 'Long-term investments',
      balance: 2890.75,
      color: Color(0xFFE8F5E8),
      borderColor: Color(0xFFC8E6C9),
      icon: Icons.savings,
    ),
    WalletCardData(
      title: 'Trading Wallet',
      subtitle: 'Active trading portfolio',
      balance: 567.32,
      color: Color(0xFFFFF3E0),
      borderColor: Color(0xFFFFCC02),
      icon: Icons.trending_up,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _cardAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _balanceAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _cardScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _cardAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _balanceOpacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _balanceAnimationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _cardAnimationController.dispose();
    _balanceAnimationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _toggleBalanceVisibility() {
    setState(() {
      _isBalanceVisible = !_isBalanceVisible;
    });
    HapticFeedback.lightImpact();
    if (_isBalanceVisible) {
      _balanceAnimationController.reverse();
    } else {
      _balanceAnimationController.forward();
    }
  }

  void _onActionTabSelected(int index) {
    setState(() {
      _selectedActionIndex = index;
    });
    HapticFeedback.selectionClick();

    final actions = ['Receive', 'Send', 'Swap', 'Buy'];
    print('Selected action: ${actions[index]}');

    // Show action-specific modal or navigate
    _showActionModal(actions[index]);
  }

  void _showActionModal(String action) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => Container(
            height: MediaQuery.of(context).size.height * 0.6,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.only(top: 10),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    '$action Action',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Implement $action functionality here',
                      style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }

   void _openTransactionDrawer() {
    HapticFeedback.lightImpact();
    _scaffoldKey.currentState?.openDrawer();
  }
  // ...existing methods...

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ActionTabBloc(),
      child: Scaffold(
        key: _scaffoldKey,
        drawer: TransactionDrawer(),
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              SizedBox(height: 40),
              AnimatedBuilder(
                animation: _cardScaleAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _cardScaleAnimation.value,
                    child: _buildWalletCarousel(),
                  );
                },
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    "Wallet Balance",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(221, 32, 32, 32),
                    ),
                  ),
                  SizedBox(width: 5),
                  GestureDetector(
                    onTap: _toggleBalanceVisibility,
                    child: AnimatedRotation(
                      turns: _isBalanceVisible ? 0 : 0.5,
                      duration: Duration(milliseconds: 300),
                      child: Icon(
                        _isBalanceVisible
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Color(0xFF6A6A6A),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  AnimatedBuilder(
                    animation: _balanceOpacityAnimation,
                    builder: (context, child) {
                      return AnimatedOpacity(
                        opacity: _isBalanceVisible ? 1.0 : 0.3,
                        duration: Duration(milliseconds: 300),
                        child: CustomPriceDisplay(
                          isVisible: _isBalanceVisible,
                          balance: _wallets[_currentCardIndex].balance,
                        ),
                      );
                    },
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: _openTransactionDrawer, // Add tap handler
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        // color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SvgPicture.asset(
                        "assets/transactions icon.svg",
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          Colors.black,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  SvgPicture.asset(
                    "assets/blockchain icon 3.svg",
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 5),
                  SvgPicture.asset(
                    "assets/Rectangle 34624893.svg",
                    width: 32,
                    height: 32,
                    fit: BoxFit.fill,
                  ),
                ],
              ),
              SizedBox(height: 10),
              // ...existing BlocConsumer code...
              BlocConsumer<ActionTabBloc, ActionTabState>(
                listener: (context, state) {
                  if (state is ActionTabUpdated) {
                    _showActionModal(state.selectedAction);
                  } else if (state is ActionTabError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  int selectedIndex = 0;
                  bool isLoading = false;

                  if (state is ActionTabInitial) {
                    selectedIndex = state.selectedIndex;
                  } else if (state is ActionTabUpdated) {
                    selectedIndex = state.selectedIndex;
                  } else if (state is ActionTabLoading) {
                    selectedIndex = state.selectedIndex;
                    isLoading = true;
                  } else if (state is ActionTabError) {
                    selectedIndex = state.selectedIndex;
                  }
                  return Stack(
                    children: [
                      ActionTabBar(
                        headings: ['Receive', 'Send', 'Swap', 'Buy'],
                        icons: [
                          Icons.download,
                          Icons.upload,
                          Icons.swap_horiz,
                          Icons.credit_card,
                        ],
                        selectedIndex: selectedIndex,
                        onTabSelected: _onActionTabSelected,
                      ),
                      if (isLoading)
                        Positioned.fill(
                          child: Container(
                            color: Colors.white.withOpacity(0.7),
                            child: Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              Expanded(child: ServicesTabBar()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWalletCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 140,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentCardIndex = index;
              });
              HapticFeedback.selectionClick();
            },
            itemCount: _wallets.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 8),
                child: _buildWalletCard(_wallets[index], index),
              );
            },
          ),
        ),
        SizedBox(height: 12),
        _buildPageIndicator(),
      ],
    );
  }

  Widget _buildWalletCard(WalletCardData wallet, int index) {
    return GestureDetector(
      onTapDown: (_) {
        _cardAnimationController.forward();
      },
      onTapUp: (_) {
        _cardAnimationController.reverse();
      },
      onTapCancel: () {
        _cardAnimationController.reverse();
      },
      onTap: () {
        HapticFeedback.mediumImpact();
        _showWalletDetails(wallet);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: wallet.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: wallet.borderColor, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Hero(
              tag: 'wallet-icon-$index',
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(wallet.icon, size: 30, color: Colors.black87),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    wallet.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    wallet.subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '\$${wallet.balance.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '+2.5%',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_wallets.length, (index) {
        return AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentCardIndex == index ? 24 : 8,
          decoration: BoxDecoration(
            color:
                _currentCardIndex == index ? Colors.black87 : Colors.grey[300],
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  void _showWalletDetails(WalletCardData wallet) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.7,
            maxChildSize: 0.9,
            minChildSize: 0.5,
            builder:
                (context, scrollController) => Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 10),
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          '${wallet.title} Details',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView(
                          controller: scrollController,
                          padding: EdgeInsets.all(20),
                          children: [
                            _buildDetailRow('Wallet Name', wallet.title),
                            _buildDetailRow('Description', wallet.subtitle),
                            _buildDetailRow(
                              'Balance',
                              '\$${wallet.balance.toStringAsFixed(2)}',
                            ),
                            _buildDetailRow('Address', '0x1234...5678'),
                            SizedBox(height: 20),
                            Text(
                              'Recent Transactions:',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
          ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(value, style: TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// Add wallet data model
class WalletCardData {
  final String title;
  final String subtitle;
  final double balance;
  final Color color;
  final Color borderColor;
  final IconData icon;

  WalletCardData({
    required this.title,
    required this.subtitle,
    required this.balance,
    required this.color,
    required this.borderColor,
    required this.icon,
  });
}
