import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../injection/injection.dart';
import '../localization/localization_service.dart';
import 'bloc/layout_bloc.dart';
import 'widgets/advanced_sidebar.dart';
import 'widgets/app_header.dart';
import 'widgets/app_navigation_bar.dart';

class AppLayout extends StatelessWidget {
  final Widget child;
  final String title;

  const AppLayout({
    super.key,
    required this.child,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LayoutBloc(),
      child: BlocBuilder<LayoutBloc, LayoutState>(
        builder: (context, state) {
          final isMobile = MediaQuery.of(context).size.width < 800;

          return Scaffold(
            body: Column(
              children: [
                // Header
                const AppHeader(),

                // Main Content Area
                Expanded(
                  child: isMobile
                      ? _buildMobileLayout(context, state)
                      : _buildDesktopLayout(state),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Desktop Layout - Sidebar yanında
  Widget _buildDesktopLayout(LayoutState state) {
    return Row(
      children: [
        // Sidebar
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: state.isSidebarOpen ? 280 : 0,
          child: state.isSidebarOpen ? const AdvancedSidebar() : null,
        ),

        // Main Content
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border(
                left: BorderSide(
                  color: Colors.grey[300]!,
                  width: 1,
                ),
              ),
            ),
            child: child,
          ),
        ),
      ],
    );
  }

  // Mobile Layout - Sidebar üstte (overlay)
  Widget _buildMobileLayout(BuildContext context, LayoutState state) {
    return Column(
      children: [
        // Main Content Area
        Expanded(
          child: Stack(
            children: [
              // Main Content
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                ),
                child: child,
              ),

              // Backdrop - Sidebar açıkken karartma
              if (state.isSidebarOpen)
                GestureDetector(
                  onTap: () {
                    context.read<LayoutBloc>().add(const CloseSidebarEvent());
                  },
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 300),
                    opacity: state.isSidebarOpen ? 1.0 : 0.0,
                    child: Container(
                      color: Colors.black.withOpacity(0.5),
                    ),
                  ),
                ),

              // Sidebar - Soldan açılır
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                left: state.isSidebarOpen ? 0 : -280,
                top: 0,
                bottom: 0,
                width: 280,
                child: const AdvancedSidebar(),
              ),
            ],
          ),
        ),

        // Bottom Navigation Bar - فقط في Mobile (yeniden çizim için dile göre dinle)
        ValueListenableBuilder<Locale>(
          valueListenable: locate<LocalizationService>().currentLocale,
          builder: (context, locale, _) {
            return AppNavigationBar(
              currentIndex: _resolveCurrentIndex(context),
            );
          },
        ),
      ],
    );
  }

  // Aktif route'a göre seçili index belirleme
  int _resolveCurrentIndex(BuildContext context) {
    final location =
        GoRouter.of(context).routeInformationProvider.value.location;

    if (location.startsWith('/categories-view')) return 2;
    if (location.startsWith('/home')) return 3;

    // Varsayılan: home
    return 3;
  }
}
