import 'package:flutter/material.dart';

class HomeScreenTabbarWidget extends StatefulWidget {
  const HomeScreenTabbarWidget({required this.onTabChanged, super.key});
  final Function(int index) onTabChanged;

  @override
  State<HomeScreenTabbarWidget> createState() => _HomeScreenTabbarWidgetState();
}

class _HomeScreenTabbarWidgetState extends State<HomeScreenTabbarWidget> {
  int selectedTabIndex = 0;
  void _onTabSelected(int index) {
    setState(() {
      selectedTabIndex = index;
      widget.onTabChanged(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => _onTabSelected(0),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: selectedTabIndex == 0 ? Colors.cyan : Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: Text('Upcoming'),
          ),
        ),
        GestureDetector(
          onTap: () => _onTabSelected(1),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: selectedTabIndex == 1 ? Colors.cyan : Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: Text('Completed'),
          ),
        ),
      ],
    );
  }
}
