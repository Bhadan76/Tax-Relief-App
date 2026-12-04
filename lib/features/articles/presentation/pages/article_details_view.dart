import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../controllers/articles_controller.dart';

/// Article detail reader.
class ArticleDetailsView extends GetView<ArticlesController> {
  const ArticleDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final expanded = false.obs;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(() {
        final article = controller.activeArticle;
        if (article.id.isEmpty || controller.apiError.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                controller.apiError.value.isEmpty
                    ? 'Article details are not available.'
                    : controller.apiError.value,
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
        final heroPath = article.heroAsset.isNotEmpty
            ? article.heroAsset
            : article.thumbnailAsset;
        final singleLineTitle = article.title.replaceAll('\n', ' ');

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 318,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(heroPath, fit: BoxFit.cover),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.35),
                            Colors.black.withValues(alpha: 0.15),
                            Colors.black.withValues(alpha: 0.72),
                          ],
                        ),
                      ),
                    ),
                    SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(18, 8, 18, 36),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _HeroActionCircle(
                                  onTap: () => Get.back<void>(),
                                  child: SvgPicture.asset(
                                    AppAssets.backWhite,
                                    width: 14,
                                    height: 14,
                                  ),
                                ),
                                const Spacer(),
                                _HeroActionCircle(
                                  onTap: () =>
                                      controller.toggleBookmark(article.id),
                                  child: SvgPicture.asset(
                                    article.isSaved
                                        ? AppAssets.bookmarkFilled
                                        : AppAssets.bookmarkWhiteCircle,
                                    width: 18,
                                    height: 18,
                                    colorFilter: article.isSaved
                                        ? const ColorFilter.mode(
                                            Colors.white,
                                            BlendMode.srcIn,
                                          )
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                _HeroActionCircle(
                                  onTap: () => Get.snackbar(
                                    'Share Article',
                                    'Sharing "$singleLineTitle"...',
                                    snackPosition: SnackPosition.BOTTOM,
                                  ),
                                  child: SvgPicture.asset(
                                    AppAssets.shareWhite,
                                    width: 18,
                                    height: 18,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryTeal,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                article.category.toUpperCase(),
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.7,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              singleLineTitle,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              article.publishedDate,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -24),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        singleLineTitle,
                        style: GoogleFonts.breeSerif(
                          fontSize: 22,
                          height: 1.25,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        article.bodyIntro,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.5,
                          height: 1.62,
                          color: const Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        article.bodySectionHeading,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        article.bodySectionContent,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.5,
                          height: 1.62,
                          color: const Color(0xFF374151),
                        ),
                      ),
                      if (expanded.value) ...[
                        const SizedBox(height: 14),
                        Text(
                          'Pro tip: Keep digital copies of W-2s, 1099s, and deductible expense receipts in your Documents vault so you can transmit them securely via fax or reference them with the AI Tax Assistant.',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            height: 1.6,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                      const SizedBox(height: 14),
                      GestureDetector(
                        onTap: () => expanded.value = !expanded.value,
                        child: Text(
                          expanded.value ? 'Show Less' : 'Read More',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _HeroActionCircle extends StatelessWidget {
  const _HeroActionCircle({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.38),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(width: 38, height: 38, child: Center(child: child)),
      ),
    );
  }
}
