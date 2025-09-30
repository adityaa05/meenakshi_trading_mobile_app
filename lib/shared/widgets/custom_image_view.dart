import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:meenakshitrading/shared/theme/app_assets.dart';
import 'package:meenakshitrading/shared/widgets/custom_local_image_view.dart';

import '../theme/app_colors.dart';

class CustomImageView extends StatelessWidget {
  final String url;
  final double width;
  final double height;
  final double? cornerRadius;
  final bool isHorizontalCard;
  final BoxFit fit;
  final bool hasBorder;
  final Color borderColor;
  final double borderWidth;
  final bool applyOverlay;
  final ColorFilter? colorFilter;
  const CustomImageView({
    super.key,
    required this.url,
    this.width = 100.0,
    this.height = 100.0,
    this.cornerRadius = 24.0,
    this.borderWidth = 1.0,
    this.isHorizontalCard = false,
    this.hasBorder = false,
    this.borderColor = AppColors.colorPrimary,
    this.fit = BoxFit.cover,
    this.applyOverlay = false,
    this.colorFilter,
  });
  @override
  Widget build(BuildContext context) {
    final isSVG = url.contains(".svg");
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: (cornerRadius != null)
                  ? isHorizontalCard
                        ? BorderRadius.only(
                            topLeft: Radius.circular(cornerRadius!),
                            bottomLeft: Radius.circular(cornerRadius!),
                          )
                        : BorderRadius.circular(cornerRadius!)
                  : BorderRadius.zero,
              child: (isSVG)
                  ? SvgPicture.network(
                      url,
                      fit: fit,
                      colorFilter: colorFilter,
                      placeholderBuilder: (context) {
                        return _buildPlaceholderWidget();
                      },
                    )
                  : CachedNetworkImage(
                      imageUrl: url,
                      fit: fit,
                      imageBuilder: (context, imageProvioder) {
                        return Container(
                          decoration: BoxDecoration(
                            shape: (cornerRadius != null)
                                ? BoxShape.rectangle
                                : BoxShape.circle,
                            border: hasBorder
                                ? Border.all(
                                    color: borderColor,
                                    width: borderWidth,
                                  )
                                : null,
                            borderRadius: (cornerRadius != null)
                                ? isHorizontalCard
                                      ? BorderRadius.only(
                                          topLeft: Radius.circular(
                                            cornerRadius!,
                                          ),
                                          bottomLeft: Radius.circular(
                                            cornerRadius!,
                                          ),
                                        )
                                      : BorderRadius.circular(cornerRadius!)
                                : null,
                            image: DecorationImage(
                              image: imageProvioder,
                              fit: fit,
                              colorFilter: colorFilter,
                              onError: (exception, stackTrace) =>
                                  debugPrint(exception.toString()),
                            ),
                          ),
                        );
                      },
                      progressIndicatorBuilder:
                          (context, str, loadingProgress) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primarySwatch.shade300,
                                value: loadingProgress.totalSize != null
                                    ? loadingProgress.downloaded /
                                          loadingProgress.totalSize!
                                    : null,
                              ),
                            );
                          },
                      errorWidget: (context, str, errorWidget) {
                        return _buildPlaceholderWidget();
                      },
                    ),
            ),
          ),
          if (applyOverlay)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  shape: (cornerRadius != null)
                      ? BoxShape.rectangle
                      : BoxShape.circle,
                  borderRadius: (cornerRadius != null)
                      ? isHorizontalCard
                            ? BorderRadius.only(
                                topLeft: Radius.circular(cornerRadius!),
                                bottomLeft: Radius.circular(cornerRadius!),
                              )
                            : BorderRadius.circular(cornerRadius!)
                      : null,
                  gradient: LinearGradient(
                    end: FractionalOffset.topCenter,
                    begin: FractionalOffset.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.15),
                      Colors.black.withValues(alpha: 0.075),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.3, 0.8],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  _buildPlaceholderWidget() {
    return const ColorFiltered(
      colorFilter: ColorFilter.mode(Colors.black26, BlendMode.srcIn),
      child: CustomLocalImageView(assetName: AppAssets.appLogo),
    );
  }
}
