import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../auth/services/auth_service.dart';
import '../../injection/injection.dart';
import '../../localization/language_switcher.dart';
import '../../storage/storage_service.dart';
import '../../theme/theme_service.dart';
import '../bloc/layout_bloc.dart';

class AppHeader extends StatefulWidget {
  const AppHeader({super.key});

  @override
  State<AppHeader> createState() => _AppHeaderState();
}

class _AppHeaderState extends State<AppHeader> {
  String userName = 'Sistem Kullanıcısı';
  String currentDate = '';
  String version = 'v1.0.0';
  String selectedProvinceName = 'دمشق';

  @override
  void initState() {
    super.initState();
    _initializeHeaderData();
  }

  void _initializeHeaderData() async {
    final now = DateTime.now();
    try {
      currentDate = DateFormat('EEEE, dd MMMM yyyy').format(now);
    } catch (e) {
      currentDate = '${now.day}/${now.month}/${now.year}';
    }

    // Kaydedilen kullanıcı adını al
    try {
      final storageService = locate<StorageService>();
      final fullName = await storageService.getString('fullName');
      final firstName = await storageService.getString('firstName');

      setState(() {
        if (fullName != null && fullName.isNotEmpty) {
          userName = fullName;
        } else if (firstName != null && firstName.isNotEmpty) {
          userName = firstName;
        } else {
          userName = 'Sistem Kullanıcısı';
        }
      });

      print('👤 Header kullanıcı adı güncellendi: $userName');
    } catch (e) {
      print('⚠️ Kullanıcı adı alınamadı: $e');
      setState(() {
        userName = 'Sistem Kullanıcısı';
      });
    }

    // Kaydedilen ili al
    try {
      final storageService = locate<StorageService>();
      final provinceName =
          await storageService.getString('selectedProvinceName');

      if (mounted && provinceName != null && provinceName.isNotEmpty) {
        setState(() {
          selectedProvinceName = provinceName;
        });
      }
    } catch (e) {
      print('⚠️ İl adı alınamadı: $e');
    }
  }

  /// İl seçim sayfasına git
  Future<void> _navigateToProvinceSelection() async {
    final result = await context.push('/area-definitions/province-selection');

    if (mounted && result == true) {
      // İl seçildi, güncelle
      _loadSelectedProvince();
    }
  }

  /// Seçili ili yükle
  Future<void> _loadSelectedProvince() async {
    try {
      final storageService = locate<StorageService>();
      final provinceName =
          await storageService.getString('selectedProvinceName');

      if (mounted) {
        setState(() {
          selectedProvinceName = provinceName ?? 'دمشق';
        });
      }
    } catch (e) {
      print('⚠️ İl adı alınamadı: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, state) {
        return ValueListenableBuilder<AppTheme>(
          valueListenable: ThemeService().currentTheme,
          builder: (context, theme, child) {
            final themeService = ThemeService();
            final colors =
                themeService.getThemeData(theme).extension<ThemeColors>() ??
                    ThemeColors.light();

            return Container(
              margin: const EdgeInsets.only(top: 20),
              height: 64,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colors.primary,
                    colors.primary.withOpacity(0.95),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Animated top border
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: 2,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            colors.accent,
                            colors.primary,
                            colors.accent.withOpacity(0.8),
                            colors.primary.withOpacity(0.8),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Bottom border radius overlay
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: colors.accent.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Header content
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 10.0, right: 10.0, left: 10.0),
                    child: Row(
                      children: [
                        // Left Section - Menu & Greeting
                        Expanded(
                          flex: 2,
                          child: Row(
                            children: [
                              // Menu Button
                              _buildModernButton(
                                icon: state.isSidebarOpen
                                    ? Icons.menu_open
                                    : Icons.menu,
                                tooltip: 'Menü',
                                onPressed: () {
                                  context
                                      .read<LayoutBloc>()
                                      .add(const ToggleSidebarEvent());
                                },
                                colors: colors,
                              ),

                              // Greeting Section - Sadece büyük ekranlarda göster
                              if (MediaQuery.of(context).size.width > 800) ...[
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Text(
                                            '👋',
                                            style: TextStyle(fontSize: 16),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Merhaba $userName',
                                            style: TextStyle(
                                              color: colors.onPrimary,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Row(
                                        children: [
                                          Text(
                                            currentDate,
                                            style: TextStyle(
                                              color: colors.onPrimary
                                                  .withOpacity(0.8),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 2),
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  colors.accent,
                                                  colors.primary
                                                ],
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: colors.primary
                                                      .withOpacity(0.3),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: Text(
                                              'Mağaza Platform $version',
                                              style: TextStyle(
                                                color: colors.onPrimary,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],

                              // İl Seçici
                              const SizedBox(width: 12),
                              _buildProvinceSelector(colors),
                            ],
                          ),
                        ),

                        // Right Section - Actions
                        Row(
                          children: [
                            // Theme Toggle
                            _buildModernButton(
                              icon: _getThemeIcon(theme),
                              tooltip: 'Tema Değiştir',
                              onPressed: () {
                                _toggleTheme();
                              },
                              colors: colors,
                            ),

                            const SizedBox(width: 8),

                            // // Notifications
                            // _buildModernButton(
                            //   icon: Icons.notifications_outlined,
                            //   tooltip: 'Bildirimler',
                            //   onPressed: () {
                            //     // Handle notifications
                            //   },
                            //   colors: colors,
                            //   badge: '3',
                            // ),

                            const SizedBox(width: 8),
                            // Language Switcher
                            const SimpleLanguageSwitcher(),

                            const SizedBox(width: 8),

                            // User Profile
                            if (MediaQuery.of(context).size.width > 800) ...[
                              _buildUserSection(colors),
                              const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildProvinceSelector(ThemeColors colors) {
    return GestureDetector(
      onTap: _navigateToProvinceSelection,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.arrow_drop_down,
              color: colors.onPrimary,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              selectedProvinceName,
              style: TextStyle(
                color: colors.onPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.location_on,
              color: colors.onPrimary,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    required ThemeColors colors,
    String? badge,
  }) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onPressed,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    icon,
                    color: colors.onPrimary,
                    size: 18,
                  ),
                ),
                if (badge != null)
                  Positioned(
                    right: 2,
                    top: 2,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 12,
                        minHeight: 12,
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserSection(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: PopupMenuButton<String>(
        offset: const Offset(0, 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: colors.surface,
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.white.withOpacity(0.2),
              child: Icon(
                Icons.person,
                color: colors.onPrimary,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: TextStyle(
                    color: colors.onPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Sistem Yöneticisi',
                  style: TextStyle(
                    color: colors.onPrimary.withOpacity(0.7),
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_drop_down,
              color: colors.onPrimary,
              size: 18,
            ),
          ],
        ),
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 'profile',
            child: Row(
              children: [
                Icon(Icons.person_outline, color: colors.onSurface),
                const SizedBox(width: 12),
                Text('Profil', style: TextStyle(color: colors.onSurface)),
              ],
            ),
          ),
          PopupMenuItem(
            value: 'settings',
            child: Row(
              children: [
                Icon(Icons.settings_outlined, color: colors.onSurface),
                const SizedBox(width: 12),
                Text('Ayarlar', style: TextStyle(color: colors.onSurface)),
              ],
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 'logout',
            child: Row(
              children: [
                const Icon(Icons.logout, color: Colors.red),
                const SizedBox(width: 12),
                Text('Çıkış Yap', style: TextStyle(color: Colors.red)),
              ],
            ),
          ),
        ],
        onSelected: (value) {
          switch (value) {
            case 'profile':
              // Handle profile
              break;
            case 'settings':
              // Handle settings
              break;
            case 'logout':
              _handleLogout();
              break;
          }
        },
      ),
    );
  }

  IconData _getThemeIcon(AppTheme theme) {
    switch (theme) {
      case AppTheme.light:
        return Icons.wb_sunny;
      case AppTheme.dark:
        return Icons.nightlight_round;
      case AppTheme.blue:
        return Icons.water_drop;
      case AppTheme.purple:
        return Icons.palette;
      default:
        return Icons.wb_sunny;
    }
  }

  void _toggleTheme() {
    final currentTheme = ThemeService().currentTheme.value;
    AppTheme newTheme;

    switch (currentTheme) {
      case AppTheme.light:
        newTheme = AppTheme.dark;
        break;
      case AppTheme.dark:
        newTheme = AppTheme.blue;
        break;
      case AppTheme.blue:
        newTheme = AppTheme.purple;
        break;
      case AppTheme.purple:
        newTheme = AppTheme.light;
        break;
      default:
        newTheme = AppTheme.light;
    }

    ThemeService().setTheme(newTheme);
  }

  void _handleLogout() async {
    try {
      // Onay diyalogu göster
      final shouldLogout = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Çıkış Yap'),
          content:
              const Text('Oturumu sonlandırmak istediğinizden emin misiniz?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('İptal'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('Çıkış Yap'),
            ),
          ],
        ),
      );

      if (shouldLogout == true) {
        print('🚪 Çıkış işlemi başlatılıyor...');

        // Loading dialog göster
        if (mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        try {
          // AuthService ile çıkış yap
          final authService = locate<AuthService>();
          await authService.logout();

          print('✅ AuthService ile çıkış başarılı');
        } catch (e) {
          print('⚠️ AuthService çıkış hatası: $e');
          // AuthService başarısız olsa bile yerel temizlik yap
          final storageService = locate<StorageService>();
          await storageService.clearAll();
        }

        // Loading dialog'u kapat
        if (mounted) {
          Navigator.of(context).pop();
        }

        print('✅ Tüm veriler temizlendi');
        print('🔄 Giriş sayfasına yönlendiriliyor...');

        // Giriş sayfasına yönlendir ve tüm stack'i temizle
        if (mounted) {
          // Tüm navigation stack'i temizle ve login sayfasına git
          context.go('/login');

          // Kullanıcıya bilgi ver
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                  '✅ Başarıyla çıkış yapıldı. Tekrar giriş yapmanız gerekiyor.'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      print('❌ Çıkış hatası: $e');

      if (mounted) {
        // Loading dialog'u kapat (eğer açıksa)
        Navigator.of(context).pop();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Çıkış hatası: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }
}
