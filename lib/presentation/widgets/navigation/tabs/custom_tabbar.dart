import 'package:flutter/material.dart';

class SlidingPillTabs extends StatefulWidget {
  final List<String> tabs;
  final List<Widget> children;
  final int initialIndex;
  final ValueChanged<int>? onChanged;
  final Color selectedColor;
  final Color backgroundColor;

  const SlidingPillTabs({
    Key? key,
    required this.tabs,
    required this.children,
    this.initialIndex = 0,
    this.onChanged,
    this.selectedColor = const Color(0xFF007BEE),
    this.backgroundColor = const Color(0xFFD3D8E0),
  }) : assert(
         tabs.length == children.length,
         "Tabs and children length must be equal",
       ),
       super(key: key);

  @override
  State<SlidingPillTabs> createState() => _SlidingPillTabsState();
}

class _SlidingPillTabsState extends State<SlidingPillTabs> {
  late int selectedIndex;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
  }

  void _onTabTap(int index) {
    setState(() {
      selectedIndex = index;
    });
    widget.onChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final double indicatorWidth = 1 / widget.tabs.length;

    return Column(
      children: [
        // Tab Bar with Sliding Indicator
        Container(
          padding: const EdgeInsets.all(6.0),
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  // Background
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: widget.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  // Sliding Indicator
                  AnimatedAlign(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    alignment: Alignment(
                      -1 + (2 * selectedIndex / (widget.tabs.length - 1)),
                      0,
                    ),
                    child: Container(
                      width: constraints.maxWidth * indicatorWidth,
                      height: 50,
                      decoration: BoxDecoration(
                        color: widget.selectedColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  // Tab Labels
                  Row(
                    children: List.generate(widget.tabs.length, (index) {
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => _onTabTap(index),
                          child: SizedBox(
                            height: 50,
                            child: Center(
                              child: Text(
                                widget.tabs[index],
                                style: TextStyle(
                                  color: index == selectedIndex
                                      ? Colors.white
                                      : Colors.grey[700],
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        // Tab Content
        Expanded(child: widget.children[selectedIndex]),
      ],
    );
  }
}
