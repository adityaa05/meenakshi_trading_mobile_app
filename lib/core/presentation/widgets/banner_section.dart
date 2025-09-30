import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';
import 'package:meenakshitrading/shared/widgets/custom_image_view.dart';
import 'package:meenakshitrading/shared/widgets/shrink_widget.dart';

import '../../domain/providers/product_providers.dart';

class BannerSection extends ConsumerStatefulWidget {
  const BannerSection({super.key});

  @override
  ConsumerState<BannerSection> createState() => _BannerSectionState();
}

class _BannerSectionState extends ConsumerState<BannerSection> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bannerNotifier = ref.watch(bannerProvider);

    if (bannerNotifier.loading) {
      return _bannerSkeleton();
    }

    if (bannerNotifier.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        children: [
          SizedBox(
            height: context.isTablet() ? 200 : 150,
            child: PageView.builder(
              controller: _pageController,
              itemCount: bannerNotifier.banners.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (_, i) {
                final banner = bannerNotifier.banners[i];
                return Padding(
                  padding: bannerNotifier.banners.length > 1
                      ? const EdgeInsets.only(right: 16.0)
                      : EdgeInsets.zero,
                  child: ShrinkWidget(
                    onPressed: (banner.bannerUrl.validate())
                        ? () {
                            openUrl(banner.bannerUrl!);
                          }
                        : null,
                    child: CustomImageView(
                      url: banner.imageUrl,
                      fit: BoxFit.fill,
                      width: double.infinity,
                      height: 180,
                      cornerRadius: 12,
                    ),
                  ),
                );
              },
            ),
          ),
          if (bannerNotifier.banners.length > 1) const SizedBox(height: 12),
          if (bannerNotifier.banners.length > 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                bannerNotifier.banners.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _currentPage == index ? 10 : 6,
                  height: _currentPage == index ? 10 : 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? Colors.black87
                        : Colors.grey.shade400,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bannerSkeleton() {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: SizedBox(
        height: 180,
        child: PageView.builder(
          itemCount: 3,
          itemBuilder: (_, __) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}
