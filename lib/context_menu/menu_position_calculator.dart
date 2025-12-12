import 'package:flutter/material.dart';
import 'package:mobile_design/context_menu/context_menu.dart';

/// Calculates optimal position for context menus
class MenuPositionCalculator {
  static const double minEdgeMargin = 24.0;
  static const double menuGap = 8.0;

  /// Calculates the optimal position for a menu
  static MenuPositionResult calculateOptimalPosition({
    required Offset childPosition,
    required Size childSize,
    required Size menuSize,
    required Size screenSize,
    required bool isOpenAbove,
    required bool isRight,
    Offset? initialOffset,
    Offset? alignmentOffset,
    MenuAlignment alignment = MenuAlignment.edge,
  }) {
    // If custom alignment offset is provided, use it directly
    if (alignmentOffset != null) {
      return MenuPositionResult(
        offset: Offset(
          (childSize.width - menuSize.width) - alignmentOffset.dx,
          childSize.height + alignmentOffset.dy,
        ),
        isOpenAbove: isOpenAbove,
        positionChanged: initialOffset != alignmentOffset,
        directionChanged: true,
      );
    }

    // Calculate available space in different directions
    final double spaceBelow =
        screenSize.height - childPosition.dy - childSize.height;
    final double spaceAbove = childPosition.dy;

    // Determine optimal position
    bool shouldOpenAbove = isOpenAbove;

    // If menu doesn't fit in current position, try the opposite
    if (shouldOpenAbove) {
      if (menuSize.height > spaceAbove && menuSize.height <= spaceBelow) {
        shouldOpenAbove = false;
      }
    } else {
      if (menuSize.height > spaceBelow && menuSize.height <= spaceAbove) {
        shouldOpenAbove = true;
      }
    }

    // Calculate horizontal offset
    double horizontalOffset = 0;

    // Apply horizontal alignment
    if (alignment == MenuAlignment.center) {
      // Center the menu horizontally
      horizontalOffset += (childSize.width - menuSize.width) / 2;
    } else if (!isRight) {
      // For right-aligned menus, we need to offset to the left
      horizontalOffset += -menuSize.width + childSize.width;
    }

    // Handle right edge overflow
    if (childPosition.dx + horizontalOffset + menuSize.width >
        screenSize.width - minEdgeMargin) {
      // Adjust to keep it on screen with minimum margin
      horizontalOffset =
          screenSize.width - childPosition.dx - menuSize.width - minEdgeMargin;

      // If this would push it off the left edge, align to left edge with minimum margin
      if (childPosition.dx + horizontalOffset < minEdgeMargin) {
        horizontalOffset = -childPosition.dx + minEdgeMargin;
      }
    }
    // Handle left edge overflow
    else if (childPosition.dx + horizontalOffset < minEdgeMargin) {
      // Align to left edge with minimum margin
      horizontalOffset = -childPosition.dx + minEdgeMargin;
    }

    // Calculate vertical offset
    double verticalOffset;

    if (shouldOpenAbove) {
      // Position above with gap
      verticalOffset = -menuSize.height - menuGap;

      // Handle top edge overflow
      if (childPosition.dy + verticalOffset < minEdgeMargin) {
        verticalOffset = -childPosition.dy + minEdgeMargin;
      }
    } else {
      // Position below with gap
      verticalOffset = childSize.height + menuGap;

      // Handle bottom edge overflow
      if (childPosition.dy +
              childSize.height +
              verticalOffset +
              menuSize.height >
          screenSize.height - minEdgeMargin) {
        verticalOffset =
            screenSize.height -
            childPosition.dy -
            childSize.height -
            menuSize.height -
            minEdgeMargin;
      }
    }

    // Create final offset
    final Offset optimalOffset = Offset(horizontalOffset, verticalOffset);

    return MenuPositionResult(
      offset: optimalOffset,
      isOpenAbove: shouldOpenAbove,
      positionChanged: initialOffset != null && optimalOffset != initialOffset,
      directionChanged: shouldOpenAbove != isOpenAbove,
    );
  }

  /// Determines the initial position based on available space
  static bool determineInitialPosition({
    required Offset childPosition,
    required Size childSize,
    required Size screenSize,
  }) {
    final double spaceBelow =
        screenSize.height - childPosition.dy - childSize.height;
    final double spaceAbove = childPosition.dy;

    // Open above only if there's extremely limited space below (less than 80px)
    // or if there's much more space above than below
    return spaceBelow < 80 || (spaceAbove > spaceBelow * 2 && spaceAbove > 60);
  }

  /// Gets the alignment for scale animation based on position
  static Alignment getScaleAlignment(
    bool isRight,
    bool openAbove, {
    MenuAlignment alignment = MenuAlignment.edge,
  }) {
    if (alignment == MenuAlignment.center) {
      return openAbove ? Alignment.bottomCenter : Alignment.topCenter;
    } else if (isRight) {
      return openAbove ? Alignment.bottomLeft : Alignment.topLeft;
    } else {
      return openAbove ? Alignment.bottomRight : Alignment.topRight;
    }
  }
}

/// Result of menu position calculation
class MenuPositionResult {
  final Offset offset;
  final bool isOpenAbove;
  final bool positionChanged;
  final bool directionChanged;

  const MenuPositionResult({
    required this.offset,
    required this.isOpenAbove,
    required this.positionChanged,
    required this.directionChanged,
  });
}
