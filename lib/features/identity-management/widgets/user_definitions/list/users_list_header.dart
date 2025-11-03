import 'package:flutter/material.dart';

// مكون رأس قائمة المستخدمين الاحترافي
class UsersListHeader extends StatefulWidget {
  final TextEditingController searchController;
  final Function(String) onSearchChanged;
  final bool? isActiveFilter;
  final Function(bool?) onActiveFilterChanged;
  final VoidCallback onRefresh;
  final VoidCallback? onAddUser;
  final bool isLoading;

  const UsersListHeader({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
    required this.isActiveFilter,
    required this.onActiveFilterChanged,
    required this.onRefresh,
    this.onAddUser,
    this.isLoading = false,
  });

  @override
  State<UsersListHeader> createState() => _UsersListHeaderState();
}

class _UsersListHeaderState extends State<UsersListHeader> 
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _isSearchFocused = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Card(
        elevation: 2,
        shadowColor: Colors.black26,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.blue.shade50,
                Colors.white,
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTitleSection(),
                const SizedBox(height: 20),
                _buildSearchAndFilters(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.people_rounded,
            size: 28,
            color: Colors.blue.shade700,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Kullanıcı Yönetimi',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Sistem kullanıcılarını yönetin',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        
        _buildActionButtons(),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // زر التحديث
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: IconButton(
            onPressed: widget.isLoading ? null : widget.onRefresh,
            icon: AnimatedRotation(
              turns: widget.isLoading ? 1 : 0,
              duration: const Duration(milliseconds: 1000),
              child: Icon(
                Icons.refresh_rounded,
                color: widget.isLoading ? Colors.grey : Colors.blue.shade600,
              ),
            ),
            tooltip: 'Yenile',
            style: IconButton.styleFrom(
              backgroundColor: Colors.blue.shade50,
              padding: const EdgeInsets.all(12),
            ),
          ),
        ),
        
        const SizedBox(width: 12),
        
        // زر إضافة مستخدم
        ElevatedButton.icon(
          onPressed: widget.onAddUser,
          icon: const Icon(Icons.add_rounded, size: 20),
          label: const Text('Yeni Kullanıcı'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green.shade600,
            foregroundColor: Colors.white,
            elevation: 2,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilters() {
    return Row(
      children: [
        // حقل البحث
        Expanded(
          flex: 2,
          child: _buildSearchField(),
        ),
        
        const SizedBox(width: 16),
        
        // فلتر الحالة
        Expanded(
          child: _buildStatusFilter(),
        ),
        
        const SizedBox(width: 16),
        
        // زر البحث المتقدم
        _buildAdvancedSearchButton(),
      ],
    );
  }

  Widget _buildSearchField() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _isSearchFocused ? Colors.blue.shade400 : Colors.grey.shade300,
          width: _isSearchFocused ? 2 : 1,
        ),
        boxShadow: _isSearchFocused ? [
          BoxShadow(
            color: Colors.blue.shade100,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ] : null,
      ),
      child: TextField(
        controller: widget.searchController,
        onChanged: widget.onSearchChanged,
        onTap: () => setState(() => _isSearchFocused = true),
        onTapOutside: (_) => setState(() => _isSearchFocused = false),
        decoration: InputDecoration(
          hintText: 'Kullanıcı ara... (ad, soyad, e-posta)',
          prefixIcon: Icon(
            Icons.search_rounded,
            color: _isSearchFocused ? Colors.blue.shade600 : Colors.grey.shade500,
          ),
          suffixIcon: widget.searchController.text.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    widget.searchController.clear();
                    widget.onSearchChanged('');
                  },
                  icon: Icon(
                    Icons.clear_rounded,
                    color: Colors.grey.shade500,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildStatusFilter() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonFormField<bool?>(
        value: widget.isActiveFilter,
        decoration: const InputDecoration(
          labelText: 'Durum Filtresi',
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        icon: Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey.shade600),
        items: const [
          DropdownMenuItem(
            value: null,
            child: Row(
              children: [
                Icon(Icons.list_rounded, size: 20, color: Colors.grey),
                SizedBox(width: 8),
                Text('Tümü'),
              ],
            ),
          ),
          DropdownMenuItem(
            value: true,
            child: Row(
              children: [
                Icon(Icons.check_circle_rounded, size: 20, color: Colors.green),
                SizedBox(width: 8),
                Text('Aktif'),
              ],
            ),
          ),
          DropdownMenuItem(
            value: false,
            child: Row(
              children: [
                Icon(Icons.cancel_rounded, size: 20, color: Colors.red),
                SizedBox(width: 8),
                Text('Pasif'),
              ],
            ),
          ),
        ],
        onChanged: widget.onActiveFilterChanged,
      ),
    );
  }

  Widget _buildAdvancedSearchButton() {
    return IconButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🔍 Gelişmiş Arama Geliştiriliyor'),
            backgroundColor: Colors.orange,
          ),
        );
      },
      icon: const Icon(Icons.tune_rounded),
      tooltip: 'Gelişmiş Arama',
      style: IconButton.styleFrom(
        backgroundColor: Colors.grey.shade100,
        padding: const EdgeInsets.all(12),
      ),
    );
  }
} 