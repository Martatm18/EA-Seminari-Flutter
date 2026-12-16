import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../theme/app_colors.dart';
import 'authors_screen.dart';
import 'books_screen.dart';
import 'permissions_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(HomeController());

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: c.currentIndex.value,
          children: const [
            BooksScreen(),
            AuthorsScreen(),
            PermissionsScreen(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Get.toNamed('/chat'),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          child: const Icon(Icons.chat),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: c.currentIndex.value,
          backgroundColor: Colors.white,
          indicatorColor: AppColors.primaryLight,
          onDestinationSelected: c.changeTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book, color: AppColors.primary),
              label: 'Libros',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              selectedIcon: Icon(Icons.people, color: AppColors.primary),
              label: 'Autores',
            ),
            NavigationDestination(
              icon: Icon(Icons.verified_user_outlined),
              selectedIcon: Icon(Icons.verified_user, color: AppColors.primary),
              label: 'Permisos',
            ),
          ],
        ),
      ),
    );
  }
}