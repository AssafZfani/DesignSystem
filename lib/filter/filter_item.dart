class FilterItem {
  final String title;
  final bool isActive;
  final bool showSortIcon;
  final bool showArrowIcon;
  final bool showCheckIcon;

  const FilterItem({
    required this.title,
    required this.isActive,
    this.showSortIcon = false,
    this.showArrowIcon = true,
    this.showCheckIcon = false,
  });
}
