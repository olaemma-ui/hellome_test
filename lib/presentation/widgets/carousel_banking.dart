import 'package:flutter/material.dart';
import 'package:hellome_test/core/theme/color_manager.dart';
import 'package:hellome_test/core/utils/asset_manager.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BankingCarousel extends StatefulWidget {
  const BankingCarousel({super.key});

  @override
  State<BankingCarousel> createState() => _BankingCarouselState();
}

class _BankingCarouselState extends State<BankingCarousel> {
  final PageController _controller = PageController();

  // Replace these with your actual image assets or network images
  final List<String> _images = [
    AssetManager.instance.carousel,
    AssetManager.instance.carousel,
    AssetManager.instance.carousel,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: [
        SizedBox(
          height: 100, // Adjust height based on design
          child: PageView.builder(
            controller: _controller,
            itemCount: _images.length,
            
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage(_images[index]),
                    fit: BoxFit.fitWidth,
                  ),
                ),
              );
            },
          ),
        ),
        SmoothPageIndicator(
          controller: _controller,
          count: _images.length,
          effect: JumpingDotEffect(
            dotHeight: 6,
            dotWidth: 6,
            activeDotColor: ColorManager.primary,
            dotColor: ColorManager.secondary.withOpacity(.7),
            spacing: 4,
          ),
        ),
      ],
    );
  }
}
