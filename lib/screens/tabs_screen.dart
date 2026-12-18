import 'package:flutter/material.dart';
import 'package:shop_app/screens/debt_screen.dart';
import 'package:shop_app/screens/home_screen.dart';
import 'package:shop_app/screens/stock_screen.dart';
import 'package:shop_app/screens/item_screen.dart';
import 'package:shop_app/screens/sell_screen.dart';
import 'package:flutter/services.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  String title = 'Demo screen';
  int _selectedPageIndex = 0;

  void _selectScreen(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    Widget activeScreen = const HomeScreen();

    if (_selectedPageIndex == 1) {
      activeScreen = const ItemScreen();
    }

    if (_selectedPageIndex == 2) {
      activeScreen = const StockScreen();
    }

    if (_selectedPageIndex == 3) {
      activeScreen = const DebtScreen();
    }

    if (_selectedPageIndex == 4) {
      activeScreen = const SellScreen();
    }

    return Scaffold(
      body: activeScreen,
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: _selectScreen,
        selectedIndex: _selectedPageIndex,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined, size: 26),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.featured_play_list_outlined),
            selectedIcon: Icon(Icons.featured_play_list),
            label: 'Items',
          ),
          const NavigationDestination(
            icon: Icon(Icons.fact_check_outlined),
            selectedIcon: Icon(Icons.fact_check),
            label: 'Stock',
          ),
          const NavigationDestination(
            icon: Icon(Icons.account_box_outlined),
            selectedIcon: Icon(Icons.account_box),
            label: 'Debt',
          ),
          const NavigationDestination(
            icon: Icon(Icons.paid_outlined),
            selectedIcon: Icon(Icons.paid),
            label: 'Sell',
          ),
        ],
      ),
    );
  }
}
