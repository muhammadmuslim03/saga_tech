import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home_controller.dart';
import 'home_tab.dart';
import 'bon_tab.dart';
import 'stock_tab.dart';
import 'profile_tab.dart';

class MainTab extends GetView<HomeController> {
  const MainTab({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = const [HomeTab(), BonTab(), StockTab(), ProfileTab()];

    return Obx(
      () => Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          iconSize: 32,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: 'Bon',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2),
              label: 'Stock',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
