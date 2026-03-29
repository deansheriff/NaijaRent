import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/constants/nigerian_constants.dart';
import '../../../../../core/widgets/shared_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  bool _showFilters = false;
  bool _isMapView = false;

  // Filter state
  String? _selectedState;
  String? _selectedLga;
  RangeValues _priceRange = const RangeValues(100000, 5000000);
  int _selectedBedrooms = 0;
  String? _selectedType;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Search Header ───────────────────────────
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                boxShadow: AppColors.subtleShadow,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          style: AppTypography.bodyMedium,
                          decoration: InputDecoration(
                            hintText: AppStrings.searchPlaceholder,
                            prefixIcon: const Icon(Icons.search_rounded, size: 22),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _showFilters
                                    ? Icons.filter_list_off_rounded
                                    : Icons.tune_rounded,
                                size: 22,
                                color: _showFilters
                                    ? AppColors.primary
                                    : AppColors.textSecondary,
                              ),
                              onPressed: () =>
                                  setState(() => _showFilters = !_showFilters),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Map / List toggle
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: IconButton(
                          icon: Icon(
                            _isMapView
                                ? Icons.view_list_rounded
                                : Icons.map_rounded,
                            color: AppColors.primary,
                          ),
                          onPressed: () =>
                              setState(() => _isMapView = !_isMapView),
                        ),
                      ),
                    ],
                  ),

                  // ── Filters Panel ──────────────────────
                  if (_showFilters) ...[
                    const SizedBox(height: 16),
                    _buildFilters(),
                  ],
                ],
              ),
            ),

            // ── Results ─────────────────────────────────
            Expanded(
              child: _isMapView ? _buildMapView() : _buildListView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // State & LGA
        Row(
          children: [
            Expanded(
              child: _dropdownField(
                'State',
                _selectedState,
                NigerianConstants.states,
                (v) => setState(() {
                  _selectedState = v;
                  _selectedLga = null;
                }),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _dropdownField(
                'LGA',
                _selectedLga,
                _selectedState != null
                    ? NigerianConstants.lgasByState[_selectedState] ?? []
                    : [],
                (v) => setState(() => _selectedLga = v),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Price Range
        Text(
          'Price Range (₦${NigerianConstants.formatNaira(_priceRange.start)} — ₦${NigerianConstants.formatNaira(_priceRange.end)})',
          style: AppTypography.labelMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        RangeSlider(
          values: _priceRange,
          min: 50000,
          max: 10000000,
          divisions: 100,
          activeColor: AppColors.primary,
          inactiveColor: AppColors.divider,
          onChanged: (v) => setState(() => _priceRange = v),
        ),

        const SizedBox(height: 8),

        // Bedrooms
        Text('Bedrooms', style: AppTypography.labelMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [0, 1, 2, 3, 4].map((n) {
            return ChoiceChip(
              label: Text(n == 0 ? 'Any' : '$n+'),
              selected: _selectedBedrooms == n,
              onSelected: (_) => setState(() => _selectedBedrooms = n),
              selectedColor: AppColors.primarySurface,
              labelStyle: AppTypography.labelSmall.copyWith(
                color: _selectedBedrooms == n
                    ? AppColors.primary
                    : AppColors.textSecondary,
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 16),

        // Property Type
        Text('Property Type', style: AppTypography.labelMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['Any', 'Self-Contained', 'Mini Flat', '2 Bed', '3 Bed', 'Duplex']
              .map((t) {
            final isSelected = _selectedType == t || (_selectedType == null && t == 'Any');
            return ChoiceChip(
              label: Text(t),
              selected: isSelected,
              onSelected: (_) =>
                  setState(() => _selectedType = t == 'Any' ? null : t),
              selectedColor: AppColors.primarySurface,
            );
          }).toList(),
        ),

        const SizedBox(height: 16),

        // Apply button
        NrButton(
          text: 'Apply Filters',
          onPressed: () => setState(() => _showFilters = false),
          useGradient: true,
        ),
        const SizedBox(height: 8),
      ],
    ).animate().fadeIn(duration: 300.ms).slideY(begin: -0.05);
  }

  Widget _dropdownField(
    String label,
    String? value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelMedium),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
          hint: Text('Select $label', style: AppTypography.bodySmall),
          items: items
              .map((s) => DropdownMenuItem(value: s, child: Text(s, style: AppTypography.bodySmall)))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildListView() {
    // Mock search results
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: NrListingCard(
            imageUrl: '',
            title: 'Modern ${index + 1} Bedroom Apartment',
            location: 'Lekki, Lagos',
            price: (500000 + index * 300000),
            priceFrequency: 'year',
            bedrooms: index + 1,
            bathrooms: index + 1,
            type: NigerianConstants.apartmentTypes[index % NigerianConstants.apartmentTypes.length],
            onTap: () {},
          ),
        );
      },
    );
  }

  Widget _buildMapView() {
    // Placeholder for flutter_map integration
    return Stack(
      children: [
        Container(
          color: AppColors.surfaceVariant,
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map_rounded,
                  size: 64,
                  color: AppColors.textTertiary,
                ),
                SizedBox(height: 12),
                Text(
                  'OpenStreetMap View',
                  style: TextStyle(color: AppColors.textTertiary),
                ),
                Text(
                  'Map loads with flutter_map package',
                  style: TextStyle(color: AppColors.textTertiary, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        // Floating results count
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              boxShadow: AppColors.mediumShadow,
            ),
            child: Row(
              children: [
                const Icon(Icons.apartment_rounded, color: AppColors.primary),
                const SizedBox(width: 12),
                Text(
                  '24 properties found',
                  style: AppTypography.titleMedium,
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => setState(() => _isMapView = false),
                  child: const Text('View List'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
