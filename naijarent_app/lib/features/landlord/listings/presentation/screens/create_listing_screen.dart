import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/constants/nigerian_constants.dart';
import '../../../../../core/widgets/shared_widgets.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  int _currentStep = 0;
  final _totalSteps = 6;

  // Step 1: Basic Info
  final _titleController = TextEditingController();
  String? _selectedType;
  String? _selectedState;
  String? _selectedLga;
  final _addressController = TextEditingController();

  // Step 4: Pricing
  final _rentController = TextEditingController();
  final _agencyFeeController = TextEditingController();
  final _cautionFeeController = TextEditingController();
  final _serviceChargeController = TextEditingController();
  String _paymentFrequency = 'Yearly';

  // Step 5: Amenities
  final Set<String> _selectedAmenities = {};

  @override
  void dispose() {
    _titleController.dispose();
    _addressController.dispose();
    _rentController.dispose();
    _agencyFeeController.dispose();
    _cautionFeeController.dispose();
    _serviceChargeController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: _prevStep,
        ),
        title: Text('Step ${_currentStep + 1} of $_totalSteps'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_currentStep + 1) / _totalSteps,
            backgroundColor: AppColors.divider,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _buildStep(),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, -4))],
        ),
        child: Row(
          children: [
            if (_currentStep > 0)
              Expanded(
                child: NrButton(
                  text: 'Previous',
                  onPressed: _prevStep,
                  isOutlined: true,
                ),
              ),
            if (_currentStep > 0) const SizedBox(width: 12),
            Expanded(
              child: NrButton(
                text: _currentStep == _totalSteps - 1 ? 'Publish Listing' : 'Next',
                onPressed: _currentStep == _totalSteps - 1 ? _publishListing : _nextStep,
                useGradient: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep() {
    return switch (_currentStep) {
      0 => _buildBasicInfo(),
      1 => _buildLocationPicker(),
      2 => _buildPhotoUpload(),
      3 => _buildPricing(),
      4 => _buildAmenities(),
      5 => _buildReview(),
      _ => const SizedBox(),
    };
  }

  Widget _buildBasicInfo() {
    return SingleChildScrollView(
      key: const ValueKey('step1'),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Basic Information', style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('Tell us about your property', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          NrTextField(label: 'Property Title', hint: 'e.g. Spacious 3 Bedroom Flat in Lekki', controller: _titleController),
          const SizedBox(height: 20),
          Text('Property Type', style: AppTypography.labelLarge),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _selectedType,
            isExpanded: true,
            decoration: const InputDecoration(hintText: 'Select type'),
            items: NigerianConstants.apartmentTypes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
            onChanged: (v) => setState(() => _selectedType = v),
          ),
          const SizedBox(height: 20),
          NrTextField(label: 'Full Address', hint: 'Street address', controller: _addressController),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('State', style: AppTypography.labelLarge),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedState,
                      isExpanded: true,
                      decoration: const InputDecoration(hintText: 'Select'),
                      items: NigerianConstants.states.map((s) => DropdownMenuItem(value: s, child: Text(s, style: AppTypography.bodySmall))).toList(),
                      onChanged: (v) => setState(() { _selectedState = v; _selectedLga = null; }),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LGA', style: AppTypography.labelLarge),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedLga,
                      isExpanded: true,
                      decoration: const InputDecoration(hintText: 'Select'),
                      items: (_selectedState != null ? NigerianConstants.lgasByState[_selectedState] ?? [] : <String>[])
                          .map((l) => DropdownMenuItem(value: l, child: Text(l, style: AppTypography.bodySmall)))
                          .toList(),
                      onChanged: (v) => setState(() => _selectedLga = v),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05);
  }

  Widget _buildLocationPicker() {
    return Container(
      key: const ValueKey('step2'),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pin Your Location', style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('Drag the pin to your exact property location', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.divider),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map_rounded, size: 64, color: AppColors.textTertiary),
                    SizedBox(height: 12),
                    Text('Interactive OpenStreetMap', style: TextStyle(color: AppColors.textTertiary)),
                    Text('Pin-drop to set location', style: TextStyle(color: AppColors.textTertiary, fontSize: 12)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05);
  }

  Widget _buildPhotoUpload() {
    return SingleChildScrollView(
      key: const ValueKey('step3'),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Property Photos', style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('Upload up to 20 photos of your property', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () {}, // TODO: Image picker
            child: Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primarySurface.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), style: BorderStyle.solid),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud_upload_rounded, size: 48, color: AppColors.primary.withValues(alpha: 0.5)),
                  const SizedBox(height: 12),
                  Text('Tap to upload photos', style: AppTypography.titleMedium.copyWith(color: AppColors.primary)),
                  const SizedBox(height: 4),
                  Text('JPG, PNG — Max 5MB each', style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Uploaded: 0/20', style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05);
  }

  Widget _buildPricing() {
    return SingleChildScrollView(
      key: const ValueKey('step4'),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Pricing', style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('Set your rental pricing details', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          Text('Payment Frequency', style: AppTypography.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: NigerianConstants.paymentFrequencies.map((f) {
              return ChoiceChip(
                label: Text(f),
                selected: _paymentFrequency == f,
                onSelected: (_) => setState(() => _paymentFrequency = f),
                selectedColor: AppColors.primarySurface,
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          NrTextField(label: 'Rent Amount (₦)', hint: 'e.g. 3,500,000', controller: _rentController, keyboardType: TextInputType.number),
          const SizedBox(height: 16),
          NrTextField(label: 'Agency Fee (₦)', hint: 'e.g. 350,000', controller: _agencyFeeController, keyboardType: TextInputType.number),
          const SizedBox(height: 16),
          NrTextField(label: 'Caution Deposit (₦)', hint: 'e.g. 350,000', controller: _cautionFeeController, keyboardType: TextInputType.number),
          const SizedBox(height: 16),
          NrTextField(label: 'Service Charge (₦)', hint: 'e.g. 500,000', controller: _serviceChargeController, keyboardType: TextInputType.number),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05);
  }

  Widget _buildAmenities() {
    return SingleChildScrollView(
      key: const ValueKey('step5'),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Amenities & Features', style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('Select all amenities available', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: NigerianConstants.amenities.map((amenity) {
              final isSelected = _selectedAmenities.contains(amenity);
              return FilterChip(
                label: Text(amenity),
                selected: isSelected,
                onSelected: (v) => setState(() {
                  if (v) {
                    _selectedAmenities.add(amenity);
                  } else {
                    _selectedAmenities.remove(amenity);
                  }
                }),
                selectedColor: AppColors.primarySurface,
                checkmarkColor: AppColors.primary,
                labelStyle: AppTypography.bodySmall.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05);
  }

  Widget _buildReview() {
    return SingleChildScrollView(
      key: const ValueKey('step6'),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Review & Publish', style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('Review your listing before publishing', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          _reviewRow('Title', _titleController.text.isEmpty ? 'Not set' : _titleController.text),
          _reviewRow('Type', _selectedType ?? 'Not set'),
          _reviewRow('State', _selectedState ?? 'Not set'),
          _reviewRow('LGA', _selectedLga ?? 'Not set'),
          _reviewRow('Address', _addressController.text.isEmpty ? 'Not set' : _addressController.text),
          _reviewRow('Rent', _rentController.text.isEmpty ? 'Not set' : '₦${_rentController.text}'),
          _reviewRow('Payment', _paymentFrequency),
          _reviewRow('Amenities', _selectedAmenities.isEmpty ? 'None selected' : '${_selectedAmenities.length} selected'),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.infoLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline_rounded, color: AppColors.info),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Your listing will be reviewed by our team before going live. This usually takes 24-48 hours.',
                    style: AppTypography.bodySmall.copyWith(color: AppColors.info),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.05);
  }

  Widget _reviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
          ),
          Expanded(child: Text(value, style: AppTypography.bodyMedium)),
        ],
      ),
    );
  }

  void _publishListing() {
    // TODO: Submit to API
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(
                color: AppColors.successLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.check_circle_rounded, size: 40, color: AppColors.success),
            ),
            const SizedBox(height: 20),
            Text('Listing Submitted!', style: AppTypography.headlineMedium, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text('Your listing is under review and will be published within 24-48 hours.', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            NrButton(text: 'Back to Listings', onPressed: () { Navigator.pop(context); context.pop(); }, useGradient: true),
          ],
        ),
      ),
    );
  }
}
