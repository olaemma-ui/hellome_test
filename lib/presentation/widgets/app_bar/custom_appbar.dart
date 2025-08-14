import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/theme/font_manager.dart';
import 'package:hellome_test/core/utils/asset_manager.dart';

class CustomAppbar extends StatelessWidget {
  final String title;
  final VoidCallback? onBackPressed;
  const CustomAppbar({super.key, required this.title, this.onBackPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: ColorManager.secondary800,
        image: DecorationImage(
          repeat: ImageRepeat.repeatX,
          image: AssetImage(AssetManager.instance.header),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (onBackPressed != null)
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: onBackPressed,
                icon: const Icon(
                  CupertinoIcons.back,
                  size: 20,
                  color: ColorManager.white,
                ),
              ),
            ),
          Expanded(
            child: Center(
              child: Text(
                title,
                style: FontManager.getTextStyle(
                  fontSize: 20,
                  fontWeight: FontManager.medium,
                  color: ColorManager.white,
                ),
              ),
            ),
          ),
          if (onBackPressed != null) SizedBox(width: 40),
        ],
      ),
    );
  }
}
