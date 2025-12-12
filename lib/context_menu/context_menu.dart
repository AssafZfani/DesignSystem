import 'package:flutter/material.dart';
import 'package:mobile_design/colors/colors.dart';
import 'package:mobile_design/context_menu/context_menu_item.dart';
import 'package:mobile_design/context_menu/menu_position_calculator.dart';
import 'package:mobile_design/elevations/elevations.dart';

/// Alignment options for the context menu
enum MenuAlignment {
  /// Align to the left/right edge (default)
  edge,

  /// Align to the center of the child widget
  center,
}

class ClContextMenu extends StatefulWidget {
  final List<ClContextMenuItem> items;
  final bool isRight;
  final Widget child;
  final Offset? alignmentOffset;
  final MenuAlignment alignment;

  const ClContextMenu({
    super.key,
    required this.items,
    required this.isRight,
    required this.child,
    this.alignmentOffset,
    this.alignment = MenuAlignment.edge,
  });

  @override
  State<ClContextMenu> createState() => _ClContextMenuState();
}

class _ClContextMenuState extends State<ClContextMenu>
    with SingleTickerProviderStateMixin {
  // Constants
  static const Duration _openDuration = Duration(milliseconds: 500);
  static const Duration _closeDuration = Duration(milliseconds: 300);
  static const Cubic _easeOutBack = Cubic(0.15, 1.31, 0.14, 0.98);
  static const Cubic _easeInCubic = Cubic(0.55, 0.055, 0.675, 0.19);

  // Controllers and animations
  AnimationController? _animController;
  Animation<double>? _fadeAnimation;
  Animation<double>? _scaleAnimation;

  // State variables
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  final FocusNode _focusNode = FocusNode();
  bool _isOpenAbove = false; // Track current position
  bool _isRemovingOverlay = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: _openDuration,
      reverseDuration: _closeDuration,
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animController!,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInQuart,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _animController!,
      curve: _easeOutBack,
      reverseCurve: _easeInCubic,
    );
  }

  @override
  void dispose() {
    // Immediately cancel any pending animations by setting to end value
    if (_animController != null) {
      _animController!.value = 0.0;
    }

    // Remove overlay immediately without animation
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }

    // Dispose resources
    _animController?.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _showOverlay() {
    if (_overlayEntry != null) return;

    // Create a key to measure the menu
    final GlobalKey menuKey = GlobalKey();

    // Get the child widget size
    final RenderBox? childBox = context.findRenderObject() as RenderBox?;
    final Size childSize = childBox?.size ?? Size.zero;

    // Get the child position to determine initial position
    final Offset? childPosition = childBox?.localToGlobal(Offset.zero);
    final Size screenSize = MediaQuery.of(context).size;

    // Determine if we should open above or below based on available space
    // Only do this if no custom alignment offset is provided
    if (childPosition != null && widget.alignmentOffset == null) {
      _isOpenAbove = MenuPositionCalculator.determineInitialPosition(
        childPosition: childPosition,
        childSize: childSize,
        screenSize: screenSize,
      );
    }

    // Initial offset
    final Offset initialOffset;
    if (widget.alignmentOffset != null) {
      // If custom alignment is provided, use it directly
      initialOffset = widget.alignmentOffset!;
      // Also respect the custom alignment for the open direction
      _isOpenAbove = initialOffset.dy < 0;
    } else {
      // Otherwise calculate based on position
      initialOffset = _isOpenAbove
          ? const Offset(0, -MenuPositionCalculator.menuGap)
          : Offset(0, childSize.height);
    }

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => _removeOverlay(),
          child: Stack(
            children: [
              CompositedTransformFollower(
                link: _layerLink,
                offset: initialOffset,
                showWhenUnlinked: true,
                child: KeyedSubtree(
                  key: menuKey,
                  child: AnimatedBuilder(
                    animation: _animController!,
                    builder: (context, child) => Opacity(
                      opacity: _fadeAnimation!.value,
                      child: Transform.scale(
                        scale: _scaleAnimation!.value,
                        alignment: MenuPositionCalculator.getScaleAlignment(
                          widget.isRight,
                          _isOpenAbove,
                          alignment: widget.alignment,
                        ),
                        child: child,
                      ),
                    ),
                    child: _buildMenuContainer(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _animController?.forward();
    _focusNode.requestFocus();

    // Adjust position after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _adjustMenuPosition(menuKey, childBox, childSize, initialOffset);
    });
  }

  void _adjustMenuPosition(
    GlobalKey menuKey,
    RenderBox? childBox,
    Size childSize,
    Offset initialOffset,
  ) {
    if (_overlayEntry == null) return;

    final RenderBox? menuBox =
        menuKey.currentContext?.findRenderObject() as RenderBox?;
    if (menuBox == null || !menuBox.hasSize) return;

    final Size menuSize = menuBox.size;
    final Size screenSize = MediaQuery.of(context).size;
    final Offset childPosition =
        childBox?.localToGlobal(Offset.zero) ?? Offset.zero;

    // Calculate optimal position
    final result = MenuPositionCalculator.calculateOptimalPosition(
      childPosition: childPosition,
      childSize: childSize,
      menuSize: menuSize,
      screenSize: screenSize,
      isOpenAbove: _isOpenAbove,
      isRight: widget.isRight,
      initialOffset: initialOffset,
      alignmentOffset: widget.alignmentOffset,
      alignment: widget.alignment,
    );

    // Only recreate if position changed or direction changed
    if (result.positionChanged || result.directionChanged) {
      _isOpenAbove = result.isOpenAbove;
      _recreateOverlay(result.offset, result.isOpenAbove);
    }
  }

  void _recreateOverlay(Offset offset, bool openAbove) {
    final oldEntry = _overlayEntry;

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Invisible layer that detects ANY touch or movement
          Positioned.fill(
            child: Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: (_) => _removeOverlay(),
              onPointerMove: (_) => _removeOverlay(),
              onPointerSignal: (_) => _removeOverlay(), // Catches mouse wheel
            ),
          ),
          // The actual menu content
          CompositedTransformFollower(
            link: _layerLink,
            offset: offset,
            showWhenUnlinked: true,
            child: AnimatedBuilder(
              animation: _animController!,
              builder: (context, child) => Opacity(
                opacity: _fadeAnimation!.value,
                child: Transform.scale(
                  scale: _scaleAnimation!.value,
                  alignment: MenuPositionCalculator.getScaleAlignment(
                    widget.isRight,
                    openAbove,
                    alignment: widget.alignment,
                  ),
                  child: child,
                ),
              ),
              child: _buildMenuContainer(),
            ),
          ),
        ],
      ),
    );

    oldEntry?.remove();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay({bool immediate = false}) {
    // If already removing, don't do anything
    if (_isRemovingOverlay || _overlayEntry == null) return;

    _isRemovingOverlay = true;

    if (immediate) {
      _animController?.value = 0.0;
      _overlayEntry?.remove();
      _overlayEntry = null;
      _isRemovingOverlay = false;
    } else {
      // Use a local variable to capture the current controller
      final controller = _animController;
      final overlay = _overlayEntry;

      controller?.reverse().then((_) {
        // Only remove if this is still the current overlay
        if (overlay == _overlayEntry && _overlayEntry != null) {
          overlay?.remove();
          if (overlay == _overlayEntry) {
            _overlayEntry = null;
          }
        }
        _isRemovingOverlay = false;
      });
    }
  }

  Widget _buildMenuContainer() {
    return IntrinsicWidth(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: DSColors.bg00,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [SoftLevel2()],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.3,
            ),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _buildMenuItems(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildMenuItems() {
    return List.generate(widget.items.length, (index) {
      final item = widget.items[index];
      final isLast = index == widget.items.length - 1;
      return Directionality(
        textDirection: widget.isRight ? TextDirection.rtl : TextDirection.ltr,
        child: ClContextMenuItem(
          key: item.key,
          title: item.title,
          isLocked: item.isLocked,
          isAlert: item.isAlert,
          isCheckable: item.isCheckable,
          isBigDivider: item.isBigDivider,
          isChecked: item.isChecked,
          isEnabled: item.isEnabled,
          prefixIconColor: item.prefixIconColor,
          suffixIconColor: item.suffixIconColor,
          prefixIcon: item.prefixIcon,
          suffixIcon: item.suffixIcon,
          onPressed: () {
            item.onPressed.call();
            _removeOverlay();
          },
          isLastIndex: isLast,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      onFocusChange: (hasFocus) {
        if (!hasFocus) {
          _removeOverlay();
        }
      },
      child: CompositedTransformTarget(
        link: _layerLink,
        child: GestureDetector(
          onTap: () {
            if (_overlayEntry == null) {
              _showOverlay();
            } else {
              _removeOverlay();
            }
          },
          child: widget.child,
        ),
      ),
    );
  }
}
