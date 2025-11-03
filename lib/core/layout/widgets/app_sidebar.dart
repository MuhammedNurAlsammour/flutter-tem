import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/menu_item.dart';

class AppSidebar extends StatefulWidget {
  const AppSidebar({super.key});

  @override
  State<AppSidebar> createState() => _AppSidebarState();
}

class _AppSidebarState extends State<AppSidebar> {
  int selectedIndex = 0;

  final List<MenuItem> menuItems = [
    MenuItem(
      icon: Icons.dashboard_outlined,
      activeIcon: Icons.dashboard,
      title: 'Kontrol Paneli',
      route: '/home',
    ),
    MenuItem(
      icon: Icons.inventory_outlined,
      activeIcon: Icons.inventory,
      title: 'Envanter Yönetimi',
      route: '/inventory',
      children: [
        MenuItem(
          icon: Icons.category_outlined,
          activeIcon: Icons.category,
          title: 'Kategoriler',
          route: '/inventory/categories',
        ),
        MenuItem(
          icon: Icons.shopping_bag_outlined,
          activeIcon: Icons.shopping_bag,
          title: 'Ürünler',
          route: '/inventory/products',
        ),
        MenuItem(
          icon: Icons.warehouse_outlined,
          activeIcon: Icons.warehouse,
          title: 'Depolar',
          route: '/inventory/warehouses',
        ),
      ],
    ),
    MenuItem(
      icon: Icons.point_of_sale_outlined,
      activeIcon: Icons.point_of_sale,
      title: 'Satışlar',
      route: '/sales',
      children: [
        MenuItem(
          icon: Icons.receipt_outlined,
          activeIcon: Icons.receipt,
          title: 'Faturalar',
          route: '/sales/invoices',
        ),
        MenuItem(
          icon: Icons.shopping_cart_outlined,
          activeIcon: Icons.shopping_cart,
          title: 'Satış Noktası',
          route: '/sales/pos',
        ),
      ],
    ),
    MenuItem(
      icon: Icons.people_outlined,
      activeIcon: Icons.people,
      title: 'Müşteriler',
      route: '/customers',
    ),
    MenuItem(
      icon: Icons.local_shipping_outlined,
      activeIcon: Icons.local_shipping,
      title: 'Tedarikçiler',
      route: '/suppliers',
    ),
    MenuItem(
      icon: Icons.analytics_outlined,
      activeIcon: Icons.analytics,
      title: 'Raporlar',
      route: '/reports',
      children: [
        MenuItem(
          icon: Icons.bar_chart_outlined,
          activeIcon: Icons.bar_chart,
          title: 'Satış Raporları',
          route: '/reports/sales',
        ),
        MenuItem(
          icon: Icons.donut_large_outlined,
          activeIcon: Icons.donut_large,
          title: 'Envanter Raporları',
          route: '/reports/inventory',
        ),
      ],
    ),
    MenuItem(
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      title: 'Ayarlar',
      route: '/settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // User Profile Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Theme.of(context).primaryColor.withOpacity(0.1),
                  Theme.of(context).primaryColor.withOpacity(0.05),
                ],
              ),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Theme.of(context).primaryColor,
                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Hoş Geldiniz',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sistem Kullanıcısı',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: menuItems.map((item) {
                return _buildMenuItem(item);
              }).toList(),
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.grey[200]!),
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Versiyon 1.0.0',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    // Handle logout
                  },
                  icon: const Icon(Icons.logout, size: 18),
                  label: const Text('Çıkış Yap'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 40),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(MenuItem item) {
    final isSelected = selectedIndex == menuItems.indexOf(item);
    final hasChildren = item.children != null && item.children!.isNotEmpty;

    return Column(
      children: [
        ListTile(
          leading: Icon(
            isSelected ? item.activeIcon : item.icon,
            color: isSelected
                ? Theme.of(context).colorScheme.onPrimary
                : Colors.grey[600],
          ),
          title: Text(
            item.title,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected
                  ? Theme.of(context).colorScheme.onPrimary
                  : Colors.grey[800],
            ),
          ),
          trailing: hasChildren
              ? Icon(
                  Icons.expand_more,
                  color: Colors.grey[600],
                )
              : null,
          selected: isSelected,
          selectedTileColor: Theme.of(context).primaryColor.withOpacity(0.1),
          onTap: () {
            setState(() {
              selectedIndex = menuItems.indexOf(item);
            });

            if (!hasChildren) {
              context.go(item.route);
            }
          },
        ),

        // Sub-menu items
        if (hasChildren && isSelected)
          ...item.children!.map((subItem) {
            return Padding(
              padding: const EdgeInsets.only(left: 16),
              child: ListTile(
                leading: Icon(
                  subItem.icon,
                  color: Colors.grey[600],
                  size: 20,
                ),
                title: Text(
                  subItem.title,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
                onTap: () {
                  context.go(subItem.route);
                },
              ),
            );
          }).toList(),
      ],
    );
  }
}
