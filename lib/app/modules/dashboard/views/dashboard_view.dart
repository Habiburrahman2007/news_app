import 'package:flutter/material.dart';
import 'package:news_app/app/modules/cari/views/cari_view.dart';
import 'package:news_app/app/modules/home/views/home_view.dart';

import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.tabIndex.value,
          children: const [HomeView(), CariView()],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.tabIndex.value,
          onTap: controller.changeTabIndex,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          items: [
            bottomNavigationBarItem(
              icon: Icons.home,
              label: 'Home',
              activeIcon: Icons.home,
            ),
            bottomNavigationBarItem(
              icon: Icons.search,
              label: 'Cari',
              activeIcon: Icons.search,
            ),
          ],
        ),
      ),
    );
  }
}

BottomNavigationBarItem bottomNavigationBarItem({
  required IconData icon,
  required String label,
  required IconData activeIcon,
}) {
  return BottomNavigationBarItem(
    icon: Icon(icon, color: Colors.grey),
    label: label,
    activeIcon: Icon(activeIcon, color: Colors.black),
  );
}
