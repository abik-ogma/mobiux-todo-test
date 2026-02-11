import 'package:flutter/material.dart';

class TodoFilterTabs extends StatelessWidget {
  const TodoFilterTabs({
    required this.selectedIndex,
    required this.onTabChanged,
    super.key,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _TabItem(
          label: 'Upcoming',
          isSelected: selectedIndex == 0,
          onTap: () => onTabChanged(0),
        ),
        _TabItem(
          label: 'Completed',
          isSelected: selectedIndex == 1,
          onTap: () => onTabChanged(1),
        ),
      ],
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.lightBlue[100] : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: isSelected ? Colors.blue[800] : Colors.grey[600],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
