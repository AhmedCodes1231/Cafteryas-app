/*import 'package:caf_app/screens/invoice_screen.dart';
import 'package:flutter/material.dart';
import 'categories_screen.dart';
import 'items_screen.dart';
import 'settings_screen.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const CategoriesScreen(),
    const ItemsScreen(),
    const InvoicesScreen(),
    const SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'Items'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Invoices'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
*/


import 'package:flutter/material.dart';
import 'categories_screen.dart';
import 'items_screen.dart';
import 'settings_screen.dart';
import 'users_screen.dart';
import 'pos_screen.dart';
import 'invoice_screen.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const CategoriesScreen(),   // التصنيفات
    const ItemsScreen(),        // المنتجات
    const UsersScreen(),        // إدارة المستخدمين
    const InvoicesScreen(),     // عرض الفواتير
    POSScreen(),                // شاشة نقاط البيع التفاعلية
    const SettingsScreen(),     // الإعدادات
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: 'التصنيفات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory), label: 'المنتجات'),
          BottomNavigationBarItem(
              icon: Icon(Icons.people), label: 'المستخدمين'),
          BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long), label: 'الفواتير'),
          BottomNavigationBarItem(
              icon: Icon(Icons.point_of_sale), label: 'POS'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }
}
/*

// screens/control_screen.dart
import 'package:flutter/material.dart';
import 'categories_screen.dart';
import 'items_screen.dart';
import 'users_screen.dart';
import 'invoice_screen.dart';
import 'pos_screen.dart';
import 'settings_screen.dart';

class ControlScreen extends StatefulWidget {
  const ControlScreen({super.key});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const CategoriesScreen(),
    const ItemsScreen(),
    const UsersScreen(),
    const InvoicesScreen(),
    POSScreen(),
    const SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'التصنيفات'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'المنتجات'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'المستخدمين'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'الفواتير'),
          BottomNavigationBarItem(icon: Icon(Icons.point_of_sale), label: 'POS'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }
}

*/