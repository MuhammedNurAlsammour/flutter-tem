import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/menu_item.dart';

// Events
abstract class LayoutEvent extends Equatable {
  const LayoutEvent();

  @override
  List<Object> get props => [];
}

class ToggleSidebarEvent extends LayoutEvent {
  const ToggleSidebarEvent();
}

class OpenSidebarEvent extends LayoutEvent {
  const OpenSidebarEvent();
}

class CloseSidebarEvent extends LayoutEvent {
  const CloseSidebarEvent();
}

class SetPageTitleEvent extends LayoutEvent {
  final String title;
  
  const SetPageTitleEvent(this.title);
  
  @override
  List<Object> get props => [title];
}

class ToggleMenuExpansionEvent extends LayoutEvent {
  final String menuTitle;
  
  const ToggleMenuExpansionEvent(this.menuTitle);
  
  @override
  List<Object> get props => [menuTitle];
}

// State
class LayoutState extends Equatable {
  final bool isSidebarOpen;
  final String pageTitle;
  final bool isLoading;
  final List<String> expandedMenus;

  const LayoutState({
    this.isSidebarOpen = false,
    this.pageTitle = '',
    this.isLoading = false,
    this.expandedMenus = const [],
  });

  LayoutState copyWith({
    bool? isSidebarOpen,
    String? pageTitle,
    bool? isLoading,
    List<String>? expandedMenus,
  }) {
    return LayoutState(
      isSidebarOpen: isSidebarOpen ?? this.isSidebarOpen,
      pageTitle: pageTitle ?? this.pageTitle,
      isLoading: isLoading ?? this.isLoading,
      expandedMenus: expandedMenus ?? this.expandedMenus,
    );
  }

  @override
  List<Object> get props => [isSidebarOpen, pageTitle, isLoading, expandedMenus];
}

// BLoC
class LayoutBloc extends Bloc<LayoutEvent, LayoutState> {
  LayoutBloc() : super(const LayoutState()) {
    on<ToggleSidebarEvent>(_onToggleSidebar);
    on<OpenSidebarEvent>(_onOpenSidebar);
    on<CloseSidebarEvent>(_onCloseSidebar);
    on<SetPageTitleEvent>(_onSetPageTitle);
    on<ToggleMenuExpansionEvent>(_onToggleMenuExpansion);
  }

  void _onToggleSidebar(
    ToggleSidebarEvent event,
    Emitter<LayoutState> emit,
  ) {
    emit(state.copyWith(isSidebarOpen: !state.isSidebarOpen));
  }

  void _onOpenSidebar(
    OpenSidebarEvent event,
    Emitter<LayoutState> emit,
  ) {
    emit(state.copyWith(isSidebarOpen: true));
  }

  void _onCloseSidebar(
    CloseSidebarEvent event,
    Emitter<LayoutState> emit,
  ) {
    emit(state.copyWith(isSidebarOpen: false));
  }

  void _onSetPageTitle(
    SetPageTitleEvent event,
    Emitter<LayoutState> emit,
  ) {
    emit(state.copyWith(pageTitle: event.title));
  }

  void _onToggleMenuExpansion(
    ToggleMenuExpansionEvent event,
    Emitter<LayoutState> emit,
  ) {
    final currentExpanded = List<String>.from(state.expandedMenus);
    if (currentExpanded.contains(event.menuTitle)) {
      currentExpanded.remove(event.menuTitle);
    } else {
      currentExpanded.add(event.menuTitle);
    }
    emit(state.copyWith(expandedMenus: currentExpanded));
  }
} 