import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/categories_data.dart';
import '../../data/products_data.dart';
import '../../providers/auth_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/misc_widgets.dart';
import '../../widgets/product_card.dart';
import '../product/product_detail_screen.dart';
import '../shop/shop_screen.dart';

class HomeScreen extends StatelessWidget {
  final void Function(int tabIndex)? onNavigateTab;
  const HomeScreen({super.key, this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final wishlistCount = context.watch<WishlistProvider>().count;
    final firstName = (user?.fullName.isNotEmpty ?? false)
        ? user!.fullName.split(' ').first
        : 'Visionary';

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.menu, size: 22),
                    const SizedBox(width: 10),
                    Text(
                      'Vision Glasses',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.search),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ShopScreen()),
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.favorite_border),
                          onPressed: () => onNavigateTab?.call(2),
                        ),
                        if (wishlistCount > 0)
                          Positioned(
                            right: 4,
                            top: 4,
                            child: CircleAvatar(
                              radius: 7,
                              backgroundColor: AppColors.danger,
                              child: Text(
                                '$wishlistCount',
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Hello, $firstName!',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 4),
            Text(
              'Ready to see the world differently today?',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            _SearchBar(
              onSubmitted: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const ShopScreen())),
            ),
            const SizedBox(height: AppSpacing.lg),
            PromoBanner(
              title: 'New Summer Collection',
              subtitle: 'Fresh frames and eyewear for your signature look.',
              buttonLabel: 'Shop Now',
              icon: Icons.wb_sunny_outlined,
              onPressed: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const ShopScreen())),
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'Categories',
              onSeeAll: () => onNavigateTab?.call(1),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: homeCategories
                  .map(
                    (c) => CategoryCircle(
                      icon: c.icon,
                      label: c.label,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              ShopScreen(initialCategory: c.category),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'Featured Products',
              onSeeAll: () => onNavigateTab?.call(1),
            ),
            const SizedBox(height: AppSpacing.md),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: featuredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.md,
                crossAxisSpacing: AppSpacing.md,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, i) {
                final product = featuredProducts[i];
                return ProductCard(
                  product: product,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(product: product),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            PromoBanner(
              title: 'Virtual Try-On',
              subtitle:
                  'See how any frame looks on you instantly with AR technology.',
              buttonLabel: 'Launch Now',
              icon: Icons.camera_alt_outlined,
              onPressed: () => _showComingSoon(context, 'Virtual Try-On'),
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(AppRadius.lg),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Eye Exams',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Book a comprehensive eye test with an expert near you.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton(
                          onPressed: () =>
                              _showComingSoon(context, 'Find a Doctor'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primaryDark,
                            side: const BorderSide(color: AppColors.primary),
                          ),
                          child: const Text('Find Doctor'),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.medical_services_outlined,
                    size: 40,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$feature is coming soon!')));
  }
}

class _SearchBar extends StatelessWidget {
  final VoidCallback onSubmitted;
  const _SearchBar({required this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSubmitted,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: context.colors.inputFill,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: context.colors.textSecondary, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Search for frames, lenses...',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            ElevatedButton(
              onPressed: onSubmitted,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(56, 36),
                padding: EdgeInsets.zero,
              ),
              child: const Text('Go', style: TextStyle(fontSize: 13)),
            ),
          ],
        ),
      ),
    );
  }
}
