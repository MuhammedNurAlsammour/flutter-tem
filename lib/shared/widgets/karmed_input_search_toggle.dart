import 'dart:async';

import 'package:flutter/material.dart';

/// Karmed Input Search Toggle Widget
/// A search input field with search icon
/// Simplified version - always expanded
class KarmedInputSearchToggle extends StatefulWidget {
  /// Search placeholder text
  final String placeholder;

  /// Search mode: auto, enter, or manual
  final SearchMode searchMode;

  /// Debounce time in milliseconds
  final int debounceTime;

  /// Auto search enabled
  final bool autoSearch;

  /// Width
  final double width;

  /// Height
  final double height;

  /// Icon size
  final double iconSize;

  /// Clear button size
  final double clearButtonSize;

  /// Search change callback
  final ValueChanged<String>? onSearchChange;

  /// Initial value
  final String? initialValue;

  const KarmedInputSearchToggle({
    super.key,
    this.placeholder = 'Arama...',
    this.searchMode = SearchMode.enter,
    this.debounceTime = 300,
    this.autoSearch = false,
    this.width = 288, // Default width
    this.height = 44, // Default height
    this.iconSize = 20, // h-5 w-5 = 20px
    this.clearButtonSize = 24, // h-6 w-6 = 24px
    this.onSearchChange,
    this.initialValue,
  });

  @override
  State<KarmedInputSearchToggle> createState() =>
      _KarmedInputSearchToggleState();
}

enum SearchMode { auto, enter, manual }

class _KarmedInputSearchToggleState extends State<KarmedInputSearchToggle> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleTextChange);

    // Set initial value
    if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
      _controller.text = widget.initialValue!;
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleTextChange() {
    // Update clear button visibility
    if (mounted) {
      setState(() {});
    }
  }

  void _handleIconClick() {
    // If in manual/enter mode, trigger search
    if (widget.searchMode == SearchMode.manual ||
        widget.searchMode == SearchMode.enter) {
      _performSearch(_controller.text);
    } else {
      // Just focus the field
      _focusNode.requestFocus();
    }
  }

  void _handleClear() {
    _controller.clear();
    _performSearch('');
    _focusNode.requestFocus();
  }

  void _handleInputChange(String value) {
    // If empty, search immediately
    if (value.isEmpty) {
      _debounceTimer?.cancel();
      _performSearch(value);
      return;
    }

    // Search mode handling
    if (widget.searchMode == SearchMode.auto ||
        (widget.autoSearch &&
            widget.searchMode != SearchMode.enter &&
            widget.searchMode != SearchMode.manual)) {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(
        Duration(milliseconds: widget.debounceTime),
        () => _performSearch(value),
      );
    }
  }

  void _performSearch(String value) {
    widget.onSearchChange?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor;

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: _focusNode.hasFocus
              ? primaryColor
              : primaryColor.withOpacity(0.5),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(9999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(9999),
        child: Stack(
          children: [
            // Input Field - Always visible
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 12,
                  right: 44, // Space for search icon
                ),
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  onChanged: _handleInputChange,
                  onSubmitted: (value) {
                    _debounceTimer?.cancel();
                    _performSearch(value);
                  },
                  decoration: InputDecoration(
                    hintText: widget.placeholder,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    hintStyle: TextStyle(
                      color: primaryColor.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ),

            // Clear Icon Button
            if (_controller.text.isNotEmpty)
              Positioned(
                top: 12,
                left: 16,
                child: GestureDetector(
                  onTap: _handleClear,
                  child: Container(
                    width: widget.clearButtonSize,
                    height: widget.clearButtonSize,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Icon(
                      Icons.close_rounded,
                      size: widget.iconSize,
                      color: primaryColor,
                    ),
                  ),
                ),
              ),

            // Search Icon Button - Right side
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                onTap: _handleIconClick,
                child: Container(
                  width: 44,
                  height: widget.height,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(9999),
                      bottomRight: Radius.circular(9999),
                    ),
                  ),
                  child: Icon(
                    Icons.search_rounded,
                    size: widget.iconSize,
                    color: primaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
