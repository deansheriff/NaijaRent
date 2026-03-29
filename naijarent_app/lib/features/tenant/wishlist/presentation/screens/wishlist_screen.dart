import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/widgets/shared_widgets.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Saved Properties'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 4,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: NrListingCard(
              imageUrl: '',
              title: 'Saved Property ${index + 1}',
              location: 'Lekki, Lagos',
              price: 1000000 + index * 500000,
              priceFrequency: 'year',
              bedrooms: index + 1,
              bathrooms: index + 1,
              type: 'Flat',
              isWishlisted: true,
              onTap: () {},
              onWishlistTap: () {},
            ),
          );
        },
      ),
    );
  }
}
