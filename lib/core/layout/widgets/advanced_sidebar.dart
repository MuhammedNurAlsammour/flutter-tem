import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/services/auth_service.dart';
import '../../../core/injection/injection.dart';
import '../../theme/theme_service.dart';
import '../bloc/layout_bloc.dart';
import '../models/menu_item.dart';

class AdvancedSidebar extends StatefulWidget {
  const AdvancedSidebar({super.key});

  @override
  State<AdvancedSidebar> createState() => _AdvancedSidebarState();
}

class _AdvancedSidebarState extends State<AdvancedSidebar>
    with TickerProviderStateMixin {
  int selectedIndex = 0;
  String? userName;
  String? userTitle;
  String? profileImageUrl;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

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
      title: 'Ülke Tanımları',
      route: '/area-definitions/province-definitions',
      children: [
        MenuItem(
          icon: Icons.category_outlined,
          activeIcon: Icons.category,
          title: 'Kategoriler',
          route: '/area-definitions/province-definitions',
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
      title: 'Ü',  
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
      icon: Icons.manage_accounts_outlined,
      activeIcon: Icons.manage_accounts,
      title: 'Kimlik Yönetimi',
      route: '/identity-management',
      children: [
        MenuItem(
          icon: Icons.person_outlined,
          activeIcon: Icons.person,
          title: 'Kullanıcı Tanımları',
          route: '/identity-management/users',
        ),
        MenuItem(
          icon: Icons.security_outlined,
          activeIcon: Icons.security,
          title: 'Rol Tanımları',
          route: '/identity-management/roles',
        ),
        MenuItem(
          icon: Icons.business_outlined,
          activeIcon: Icons.business,
          title: 'Müşteri Tanımları',
          route: '/identity-management/customers',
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
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _animationController.forward();
    _loadUserData();
    _updateSelectedIndex();
  }

  void _updateSelectedIndex() {
    // Get current route and update selected index
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentRoute = GoRouterState.of(context).uri.toString();
      for (int i = 0; i < menuItems.length; i++) {
        if (menuItems[i].route == currentRoute) {
          if (mounted) {
            setState(() {
              selectedIndex = i;
            });
          }
          break;
        }
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    setState(() {
      userName = 'Kullanıcı';
      userTitle = 'Sistem Yöneticisi';
      profileImageUrl = null; // Default avatar will be shown
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, state) {
        return ValueListenableBuilder<AppTheme>(
          valueListenable: ThemeService().currentTheme,
          builder: (context, theme, child) {
            final themeService = ThemeService();
            final colors =
                themeService.getThemeData(theme).extension<ThemeColors>() ??
                    ThemeColors.light();

            return SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Container(
                  width: 280,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: colors.sidebarBackground,
                    borderRadius: isMobile
                        ? const BorderRadius.only(
                            topRight: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          )
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(isMobile ? 0.25 : 0.15),
                        blurRadius: isMobile ? 30 : 20,
                        offset: Offset(isMobile ? 6 : 4, 0),
                      ),
                    ],
                  ),
                  child: CustomScrollbar(
                    colors: colors,
                    child: Column(
                      children: [
                        // Logo Section
                        _buildLogoSection(colors, state),

                        // Menu Items
                        Expanded(
                          child: _buildMenuSection(colors),
                        ),

                        // Theme Selector
                        _buildThemeSelector(colors),

                        // Divider
                        Container(
                          height: 1,
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                colors.sidebarText.withOpacity(0.3),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),

                        // User Profile Section
                        _buildUserProfileSection(colors),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLogoSection(ThemeColors colors, LayoutState state) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colors.primary, colors.accent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: colors.primary.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.store,
              color: colors.onPrimary,
              size: 24,
            ),
          ),
          if (state.isSidebarOpen) ...[
            const SizedBox(width: 16),
            Expanded(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 300),
                opacity: state.isSidebarOpen ? 1.0 : 0.0,
                child: Text(
                  'Mağaza Platform',
                  style: TextStyle(
                    color: colors.sidebarText,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
          // Kapatma butonu - Sadece mobil cihazlarda göster
          if (isMobile && state.isSidebarOpen) ...[
            const SizedBox(width: 8),
            Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () {
                  context.read<LayoutBloc>().add(const CloseSidebarEvent());
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    Icons.close,
                    color: colors.sidebarText.withOpacity(0.7),
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMenuSection(ThemeColors colors) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        return _buildMenuItem(menuItems[index], index, colors);
      },
    );
  }

  Widget _buildMenuItem(MenuItem item, int index, ThemeColors colors) {
    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, state) {
        final isSelected = selectedIndex == index;
        final hasChildren = item.children != null && item.children!.isNotEmpty;
        final isExpanded = state.expandedMenus.contains(item.title);
        // Seçili item için gradient
        return TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 300 + (index * 50)),
          tween: Tween(begin: 0.0, end: 1.0),
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset((1 - value) * 20, 0),
              child: Opacity(
                opacity: value,
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        // Seçili item için gradient
                        gradient: isSelected
                            ? LinearGradient(
                                colors: [
                                  colors.primary.withOpacity(0.15),
                                  colors.accent.withOpacity(0.1),
                                ],
                              )
                            : null,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            final isMobile =
                                MediaQuery.of(context).size.width < 800;

                            setState(() {
                              selectedIndex = index;
                            });

                            if (hasChildren) {
                              context.read<LayoutBloc>().add(
                                    ToggleMenuExpansionEvent(item.title),
                                  );
                            } else {
                              context.go(item.route);
                              // Mobil cihazlarda sidebar'ı otomatik kapat
                              if (isMobile) {
                                context
                                    .read<LayoutBloc>()
                                    .add(const CloseSidebarEvent());
                              }
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                _buildIconContainer(
                                  isSelected ? item.activeIcon : item.icon,
                                  isSelected,
                                  colors,
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: TextStyle(
                                      color: isSelected
                                          ? colors.onPrimary
                                          : colors.sidebarText,
                                      fontSize: 14,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.w500,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ),
                                if (hasChildren)
                                  AnimatedRotation(
                                    turns: isExpanded ? 0.25 : 0,
                                    duration: const Duration(milliseconds: 200),
                                    child: Icon(
                                      Icons.keyboard_arrow_right,
                                      color:
                                          colors.sidebarText.withOpacity(0.6),
                                      size: 20,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Submenu items with animation
                    if (hasChildren)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: isExpanded ? (item.children!.length * 40.0) : 0,
                        child: AnimatedOpacity(
                          opacity: isExpanded ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 300),
                          child: SingleChildScrollView(
                            child: Column(
                              children: item.children!.map((subItem) {
                                return _buildSubMenuItem(subItem, colors);
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildIconContainer(
      IconData icon, bool isSelected, ThemeColors colors) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color:
            isSelected ? colors.primary.withOpacity(0.15) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isSelected
            ? Border.all(color: colors.primary.withOpacity(0.3), width: 1)
            : null,
      ),
      child: Icon(
        icon,
        color: isSelected ? colors.onPrimary : colors.sidebarIcon,
        size: 20,
      ),
    );
  }

  Widget _buildSubMenuItem(MenuItem subItem, ThemeColors colors) {
    return Container(
      margin: const EdgeInsets.only(left: 20, bottom: 2),
      height: 40,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            final isMobile = MediaQuery.of(context).size.width < 800;

            context.go(subItem.route);
            // Mobil cihazlarda sidebar'ı otomatik kapat
            if (isMobile) {
              context.read<LayoutBloc>().add(const CloseSidebarEvent());
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(
                  subItem.icon,
                  color: colors.sidebarText.withOpacity(0.7),
                  size: 16,
                ),
                const SizedBox(width: 12),
                Text(
                  subItem.title,
                  style: TextStyle(
                    color: colors.sidebarText,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThemeSelector(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tema',
            style: TextStyle(
              color: colors.sidebarText.withOpacity(0.7),
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: AppTheme.values.map((theme) {
              return _buildThemeOption(theme, colors);
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption(AppTheme theme, ThemeColors colors) {
    final isSelected = ThemeService().currentTheme.value == theme;
    final themeColors = _getThemePreviewColors(theme);

    return Expanded(
      child: GestureDetector(
        onTap: () => ThemeService().setTheme(theme),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          height: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: isSelected
                ? Border.all(color: colors.primary, width: 2)
                : Border.all(color: colors.sidebarText.withOpacity(0.2)),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              gradient: LinearGradient(
                colors: [themeColors.primary, themeColors.accent],
              ),
            ),
          ),
        ),
      ),
    );
  }

  ThemeColors _getThemePreviewColors(AppTheme theme) {
    switch (theme) {
      case AppTheme.light:
        return ThemeColors.light();
      case AppTheme.dark:
        return ThemeColors.dark();
      case AppTheme.blue:
        return ThemeColors.blue();
      case AppTheme.purple:
        return ThemeColors.purple();
    }
  }

  Widget _buildUserProfileSection(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: PopupMenuButton<String>(
        offset: const Offset(0, -200),
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: colors.primary.withOpacity(0.2),
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: colors.primary,
                backgroundImage: profileImageUrl != null
                    ? NetworkImage(profileImageUrl!)
                    : null,
                child: profileImageUrl == null
                    ? Icon(
                        Icons.person,
                        color: colors.onPrimary,
                        size: 20,
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName ?? 'Kullanıcı',
                      style: TextStyle(
                        color: colors.sidebarText,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      userTitle ?? 'Çalışan',
                      style: TextStyle(
                        color: colors.sidebarText.withOpacity(0.7),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.more_vert,
                color: colors.sidebarText.withOpacity(0.6),
                size: 18,
              ),
            ],
          ),
        ),
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 'profile',
            child: _buildPopupMenuItem(
              Icons.person_outline,
              'Profil',
              colors,
            ),
          ),
          PopupMenuItem(
            value: 'settings',
            child: _buildPopupMenuItem(
              Icons.settings_outlined,
              'Ayarlar',
              colors,
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 'logout',
            child: _buildPopupMenuItem(
              Icons.logout,
              'Çıkış Yap',
              colors,
              isDestructive: true,
            ),
          ),
        ],
        onSelected: (value) async {
          switch (value) {
            case 'profile':
              // Handle profile
              break;
            case 'settings':
              // Handle settings
              break;
            case 'logout':
              final authService = locate<AuthService>();
              await authService.logout();
              if (mounted) {
                context.go('/login');
              }
              break;
          }
        },
      ),
    );
  }

  Widget _buildPopupMenuItem(
    IconData icon,
    String title,
    ThemeColors colors, {
    bool isDestructive = false,
  }) {
    final color = isDestructive ? colors.error : colors.onSurface;

    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class CustomScrollbar extends StatelessWidget {
  final Widget child;
  final ThemeColors colors;

  const CustomScrollbar({
    super.key,
    required this.child,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return RawScrollbar(
      thumbColor: colors.primary.withOpacity(0.6),
      trackColor: colors.primary.withOpacity(0.1),
      trackBorderColor: Colors.transparent,
      radius: const Radius.circular(4),
      thickness: 6,
      child: child,
    );
  }
}
