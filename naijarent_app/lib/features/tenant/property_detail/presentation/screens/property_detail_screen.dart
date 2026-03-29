import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/constants/nigerian_constants.dart';

class PropertyDetailScreen extends StatefulWidget {
  final String propertyId;

  const PropertyDetailScreen({super.key, required this.propertyId});

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  int _currentImageIndex = 0;
  bool _isWishlisted = false;

  // Mock property data
  final _property = {
    'title': 'Luxury 3 Bedroom Flat with BQ',
    'location': 'Lekki Phase 1, Eti-Osa, Lagos',
    'price': 3500000,
    'priceFrequency': 'year',
    'agencyFee': 350000,
    'cautionFee': 350000,
    'serviceCharge': 500000,
    'agreementFee': 100000,
    'bedrooms': 3,
    'bathrooms': 3,
    'type': '3 Bedroom Flat',
    'description':
        'Beautiful and well-maintained 3-bedroom flat located in a serene environment in Lekki Phase 1. The apartment features modern finishes, spacious rooms with ensuite bathrooms, a large living area, and a fully fitted kitchen. The compound has 24/7 security, ample parking space, and a backup generator. Close to major roads and shopping centers.',
    'isFurnished': false,
    'petFriendly': false,
    'hasParking': true,
    'latitude': 6.4326,
    'longitude': 3.4767,
    'amenities': [
      'NEPA / PHCN Light',
      'Generator / Inverter',
      'Prepaid Meter',
      'Water Supply',
      'Borehole',
      'Security Guard',
      'Gated Estate',
      'Parking Space',
      'POP Ceiling',
      'Tiled Floor',
      'Wardrobes',
      'Kitchen Cabinets',
      'Water Heater',
      'Ensuite Rooms',
    ],
    'landlord': {
      'name': 'Adeleke Properties',
      'rating': 4.8,
      'isVerified': true,
      'responseRate': '95%',
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Image Gallery ─────────────────────────────
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.surface,
            leading: _circleButton(
              Icons.arrow_back_ios_rounded,
              () => context.pop(),
            ),
            actions: [
              _circleButton(
                Icons.share_rounded,
                _shareOnWhatsApp,
              ),
              _circleButton(
                _isWishlisted
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                () => setState(() => _isWishlisted = !_isWishlisted),
                color: _isWishlisted ? AppColors.accent : null,
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Image placeholder
                  Container(
                    color: AppColors.surfaceVariant,
                    child: const Center(
                      child: Icon(
                        Icons.apartment_rounded,
                        size: 80,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                  // Gradient overlay
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColors.cardOverlayGradient,
                    ),
                  ),
                  // Image counter
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.photo_camera_rounded,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '1/8',
                            style: AppTypography.labelSmall.copyWith(
                              color: Colors.white,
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

          // ── Content ───────────────────────────────────
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Type badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primarySurface,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          _property['type'] as String,
                          style: AppTypography.labelSmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Text(
                        _property['title'] as String,
                        style: AppTypography.headlineLarge,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 16,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _property['location'] as String,
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms),

                const SizedBox(height: 20),

                // ── Price Card ────────────────────────────
                _buildPriceCard().animate(delay: 200.ms).fadeIn(duration: 400.ms).slideY(begin: 0.05),

                const SizedBox(height: 20),

                // ── Key Features ──────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      _featureTile(Icons.bed_rounded, '${_property['bedrooms']}', 'Bedrooms'),
                      _featureTile(Icons.bathtub_rounded, '${_property['bathrooms']}', 'Bathrooms'),
                      _featureTile(
                        Icons.chair_rounded,
                        (_property['isFurnished'] as bool) ? 'Yes' : 'No',
                        'Furnished',
                      ),
                      _featureTile(
                        Icons.local_parking_rounded,
                        (_property['hasParking'] as bool) ? 'Yes' : 'No',
                        'Parking',
                      ),
                    ],
                  ),
                ).animate(delay: 300.ms).fadeIn(duration: 400.ms),

                const SizedBox(height: 24),

                // ── Description ───────────────────────────
                _sectionTitle('Description'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    _property['description'] as String,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.7,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ── Amenities ─────────────────────────────
                _sectionTitle('Amenities'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (_property['amenities'] as List<String>)
                        .map((a) => _amenityChip(a))
                        .toList(),
                  ),
                ),

                const SizedBox(height: 24),

                // ── Location Map ──────────────────────────
                _sectionTitle('Location'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      // Map container placeholder
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.map_rounded, size: 48, color: AppColors.textTertiary),
                              SizedBox(height: 8),
                              Text('OpenStreetMap', style: TextStyle(color: AppColors.textTertiary)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Google Maps button
                      OutlinedButton.icon(
                        onPressed: _openGoogleMaps,
                        icon: const Icon(Icons.open_in_new_rounded, size: 18),
                        label: const Text('View on Google Maps'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 44),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ── Landlord Info ─────────────────────────
                _sectionTitle('Listed By'),
                _buildLandlordCard(),

                const SizedBox(height: 100), // Space for bottom bar
              ],
            ),
          ),
        ],
      ),

      // ── Bottom Action Bar ─────────────────────────────
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    NigerianConstants.formatNairaFull(_property['price'] as int),
                    style: AppTypography.priceTag.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    'per ${_property['priceFrequency']}',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Request Inspection'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleButton(IconData icon, VoidCallback onTap, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            shape: BoxShape.circle,
            boxShadow: AppColors.subtleShadow,
          ),
          child: Icon(icon, size: 20, color: color ?? AppColors.textPrimary),
        ),
      ),
    );
  }

  Widget _buildPriceCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primarySurface.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            _priceRow('Annual Rent', _property['price'] as int),
            const Divider(height: 16),
            _priceRow('Agency Fee', _property['agencyFee'] as int),
            _priceRow('Caution Deposit', _property['cautionFee'] as int),
            _priceRow('Service Charge', _property['serviceCharge'] as int),
            _priceRow('Agreement Fee', _property['agreementFee'] as int),
            const Divider(height: 16),
            _priceRow(
              'Total Move-in Cost',
              (_property['price'] as int) +
                  (_property['agencyFee'] as int) +
                  (_property['cautionFee'] as int) +
                  (_property['serviceCharge'] as int) +
                  (_property['agreementFee'] as int),
              isBold: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceRow(String label, int amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isBold
                ? AppTypography.titleMedium
                : AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
          ),
          Text(
            NigerianConstants.formatNairaFull(amount),
            style: isBold
                ? AppTypography.priceSmall.copyWith(color: AppColors.primary)
                : AppTypography.titleMedium,
          ),
        ],
      ),
    );
  }

  Widget _featureTile(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          children: [
            Icon(icon, size: 22, color: AppColors.primary),
            const SizedBox(height: 6),
            Text(value, style: AppTypography.titleMedium),
            Text(
              label,
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Text(title, style: AppTypography.headlineSmall),
    );
  }

  Widget _amenityChip(String name) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_rounded, size: 14, color: AppColors.success),
          const SizedBox(width: 6),
          Text(name, style: AppTypography.bodySmall),
        ],
      ),
    );
  }

  Widget _buildLandlordCard() {
    final landlord = _property['landlord'] as Map<String, dynamic>;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.primarySurface,
              child: const Icon(Icons.person_rounded, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(landlord['name'], style: AppTypography.titleMedium),
                      if (landlord['isVerified'] == true) ...[
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.verified_rounded,
                          size: 16,
                          color: AppColors.info,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 14, color: AppColors.secondary),
                      const SizedBox(width: 2),
                      Text(
                        '${landlord['rating']}',
                        style: AppTypography.labelSmall,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${landlord['responseRate']} response rate',
                        style: AppTypography.labelSmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline_rounded),
              color: AppColors.primary,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  void _shareOnWhatsApp() async {
    final text =
        'Check out this property: ${_property['title']} — ${NigerianConstants.formatNairaFull(_property['price'] as int)}/year in ${_property['location']}';
    final url = Uri.parse(
      'https://wa.me/?text=${Uri.encodeComponent(text)}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void _openGoogleMaps() async {
    final lat = _property['latitude'] as double;
    final lng = _property['longitude'] as double;
    final url = Uri.parse('https://www.google.com/maps?q=$lat,$lng');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
