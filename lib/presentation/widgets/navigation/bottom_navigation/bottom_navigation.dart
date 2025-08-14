import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:showcaseview/showcaseview.dart';
import 'bottom_navigation_bloc.dart';

class CustomBottomNavBar extends StatelessWidget {
  final VoidCallback onFabPressed;
  final List<NavItem> items;

  const CustomBottomNavBar({
    super.key,
    required this.onFabPressed,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBloc, NavigationState>(
      builder: (context, state) {
        return BottomAppBar(
          // shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          color: ColorManager.background,

          child: SizedBox(
            height: 65,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(context, items[0], 0, state.selectedIndex),
                _buildNavItem(context, items[1], 1, state.selectedIndex),
                const SizedBox(width: 40), // Space for FAB
                _buildNavItem(context, items[2], 2, state.selectedIndex),
                _buildNavItem(context, items[3], 3, state.selectedIndex),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    NavItem item,
    int index,
    int selectedIndex,
  ) {
    final isSelected = index == selectedIndex;
    return Showcase(
      toolTipMargin: 30,
      key: item.key,
      title: item.title,
      description: item.description,

      descTextStyle: FontManager.getTextStyle(
        fontSize: 16,
        color: ColorManager.textSecondary,
      ),
      titleTextStyle: FontManager.getTextStyle(
        fontSize: 20,
        color: ColorManager.secondaryBase500,
        fontWeight: FontManager.bold,
      ),
      descriptionPadding: EdgeInsets.symmetric(vertical: 12),
      titlePadding: EdgeInsets.symmetric(horizontal: 24).copyWith(top: 12),
      tooltipPadding: EdgeInsets.all(16),
      tooltipActionConfig: TooltipActionConfig(
        alignment: MainAxisAlignment.spaceBetween,
      ),
      tooltipActions: [
        // TooltipActionButton(type: TooltipDefaultActionType.next),
        TooltipActionButton(
          type: TooltipDefaultActionType.previous,
          name: 'Prev',
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          textStyle: FontManager.getTextStyle(
            color: ColorManager.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        if (item.isLast == false)
          TooltipActionButton(
            type: TooltipDefaultActionType.next,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            textStyle: FontManager.getTextStyle(
              color: ColorManager.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
      ],
      targetBorderRadius: BorderRadius.circular(12),
      targetPadding: EdgeInsets.all(8),
      tooltipBorderRadius: BorderRadius.circular(16),
      child: GestureDetector(
        onTap: () {
          context.read<NavigationBloc>().add(NavigateTo(index));
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, color: isSelected ? Colors.blue : Colors.grey),
            Text(
              item.label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.blue : Colors.grey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NavItem {
  final IconData icon;
  final String label;
  final String title;
  final String description;
  final GlobalKey key;
  final bool? isLast;
  NavItem({
    required this.icon,
    required this.label,
    required this.key,
    required this.title,
    this.isLast = false,
    required this.description,
  });
}
