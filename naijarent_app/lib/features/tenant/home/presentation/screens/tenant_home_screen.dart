import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../../app/router.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/nigerian_constants.dart';
import '../../../../../core/widgets/shared_widgets.dart';

class TenantHomeScreen extends StatefulWidget {
  const TenantHomeScreen({super.key});

  @override
  State<TenantHomeScreen> createState() => _TenantHomeScreenState();
}

class _TenantHomeScreenState extends State<TenantHomeScreen> {
  final _searchController = TextEditingController();

  // Mock data
  final List<Map<String, dynamic>> _featuredListings = [
    {
      'id': '1',
      'title': 'Luxury 3 Bedroom Flat in Lekki Phase 1',
      'location': 'Lekki Phase 1, Lagos',
      'price': 3500000,
      'priceFrequency': 'year',
      'bedrooms': 3,
      'bathrooms': 3,
      'type': '3 Bedroom Flat',
      'imageUrl': '',
      'isFeatured': true,
    },
    {
      'id': '2',
      'title': 'Spacious Mini Flat in Yaba',
      'location': 'Yaba, Lagos',
      'price': 800000,
      'priceFrequency': 'year',
      'bedrooms': 1,
      'bathrooms': 1,
      'type': 'Mini Flat',
      'imageUrl': '',
      'isFeatured': true,
    },
    {
      'id': '3',
      'title': 'Modern Self-Contained in Wuse 2',
      'location': 'Wuse 2, FCT - Abuja',
      'price': 600000,
      'priceFrequency': 'year',
      'bedrooms': 1,
      'bathrooms': 1,
      'type': 'Self-Contained',
      'imageUrl': '',
      'isFeatured': false,
    },
    {
      'id': '4',
      'title': 'Executive 4 Bedroom Duplex',
      'location': 'GRA, Port Harcourt',
      'price': 5000000,
      'priceFrequency': 'year',
      'bedrooms': 4,
      'bathrooms': 4,
      'type': 'Duplex',
      'imageUrl': '',
      'isFeatured': false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── App Bar ───────────────────────────────────
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            expandedHeight: 160,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Top Row ─────────────────────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hello, Tenant 👋',
                                  style: AppTypography.bodyMedium.copyWith(
                                    color: Colors.white.withValues(alpha: 0.8),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Find your next home',
                                  style: AppTypography.headlineMedium.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                _iconButton(
                                  Icons.notifications_outlined,
                                  () => context.push(RoutePaths.tenantNotifications),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Spacer(),
                        // ── Search Bar ──────────────────────
                        GestureDetector(
                          onTap: () => context.go(RoutePaths.tenantSearch),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: AppColors.subtleShadow,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.search_rounded,
                                  color: AppColors.textTertiary,
                                  size: 22,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  AppStrings.searchPlaceholder,
                                  style: AppTypography.bodyMedium.copyWith(
                                    color: AppColors.textTertiary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Quick Filters ─────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 0, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Property Types',
                    style: AppTypography.titleLarge.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _filterChip('All', true),
                        _filterChip('Self-Contained', false),
                        _filterChip('Mini Flat', false),
                        _filterChip('2 Bedroom', false),
                        _filterChip('3 Bedroom', false),
                        _filterChip('Duplex', false),
                        const SizedBox(width: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms),
          ),

          // ── Featured Section ──────────────────────────
          SliverToBoxAdapter(
            child: _sectionHeader(
              AppStrings.featuredListings,
              onSeeAll: () {},
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _featuredListings
                    .where((l) => l['isFeatured'] == true)
                    .length,
                itemBuilder: (context, index) {
                  final listing = _featuredListings
                      .where((l) => l['isFeatured'] == true)
                      .toList()[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: SizedBox(
                      width: 260,
                      child: NrListingCard(
                        imageUrl: listing['imageUrl'],
                        title: listing['title'],
                        location: listing['location'],
                        price: listing['price'],
                        priceFrequency: listing['priceFrequency'],
                        bedrooms: listing['bedrooms'],
                        bathrooms: listing['bathrooms'],
                        type: listing['type'],
                        isFeatured: listing['isFeatured'],
                        onTap: () =>
                            context.push('/property/${listing['id']}'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ── Recently Added ────────────────────────────
          SliverToBoxAdapter(
            child: _sectionHeader(
              AppStrings.recentlyAdded,
              onSeeAll: () {},
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final listing = _featuredListings[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: NrListingCard(
                      imageUrl: listing['imageUrl'],
                      title: listing['title'],
                      location: listing['location'],
                      price: listing['price'],
                      priceFrequency: listing['priceFrequency'],
                      bedrooms: listing['bedrooms'],
                      bathrooms: listing['bathrooms'],
                      type: listing['type'],
                      isFeatured: listing['isFeatured'],
                      onTap: () =>
                          context.push('/property/${listing['id']}'),
                    ),
                  );
                },
                childCount: _featuredListings.length,
              ),
            ),
          ),

          // ── Popular Locations ─────────────────────────
          SliverToBoxAdapter(
            child: _sectionHeader('Popular Locations', onSeeAll: () {}),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _locationChip('Lagos', Icons.location_city_rounded, AppColors.primary),
                  _locationChip('Abuja', Icons.account_balance_rounded, AppColors.secondaryDark),
                  _locationChip('Port Harcourt', Icons.apartment_rounded, AppColors.info),
                  _locationChip('Ibadan', Icons.home_rounded, AppColors.accent),
                  _locationChip('Kano', Icons.villa_rounded, AppColors.success),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _iconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _filterChip(String label, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) {},
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.primarySurface,
        labelStyle: AppTypography.labelMedium.copyWith(
          color: isSelected ? AppColors.primary : AppColors.textSecondary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? AppColors.primary : AppColors.divider,
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title, {VoidCallback? onSeeAll}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTypography.headlineSmall),
          if (onSeeAll != null)
            TextButton(
              onPressed: onSeeAll,
              child: Text(
                'See All',
                style: AppTypography.labelLarge.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _locationChip(String name, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          width: 100,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 28, color: color),
              const SizedBox(height: 8),
              Text(
                name,
                style: AppTypography.labelMedium.copyWith(color: color),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
