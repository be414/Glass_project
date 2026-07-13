import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../providers/cart_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/buttons.dart';
import '../../widgets/glasses_painter.dart';
import '../cart/cart_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final wishlist = context.watch<WishlistProvider>();
    final cart = context.watch<CartProvider>();
    final isWishlisted = wishlist.isWishlisted(product.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          IconButton(
            icon: Icon(
              isWishlisted ? Icons.favorite : Icons.favorite_border,
              color: isWishlisted ? AppColors.danger : null,
            ),
            onPressed: () => context.read<WishlistProvider>().toggle(product),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            SizedBox(
              height: 240,
              child: GlassesArt(frameColor: product.frameColor, isSunglasses: product.isSunglasses),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(product.subtitle, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 4),
            Text(product.name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22)),
            const SizedBox(height: 8),
            Row(
              children: [
                Row(
                  children: List.generate(5, (i) {
                    final filled = i < product.rating.round();
                    return Icon(
                      filled ? Icons.star : Icons.star_border,
                      size: 16,
                      color: AppColors.star,
                    );
                  }),
                ),
                const SizedBox(width: 6),
                Text('${product.rating}', style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 24),
            ),
            const SizedBox(height: AppSpacing.md),
            Text('Description', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(product.description, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: cart.isInCart(product.id) ? 'Added to Cart' : 'Add to Cart',
                  onPressed: () {
                    context.read<CartProvider>().add(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.name} added to cart'),
                        action: SnackBarAction(
                          label: 'View Cart',
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const CartScreen()),
                          ),
                        ),
                      ),
                    );
                  },
                  trailingIcon: Icons.shopping_cart_outlined,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
