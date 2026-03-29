import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../../../../app/theme/app_typography.dart';
import '../../../../../core/constants/nigerian_constants.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedNav = 0;

  final _navItems = [
    {'icon': Icons.dashboard_rounded, 'label': 'Overview'},
    {'icon': Icons.people_rounded, 'label': 'Users'},
    {'icon': Icons.apartment_rounded, 'label': 'Listings'},
    {'icon': Icons.verified_user_rounded, 'label': 'Verification'},
    {'icon': Icons.payment_rounded, 'label': 'Payments'},
    {'icon': Icons.card_membership_rounded, 'label': 'Subscriptions'},
    {'icon': Icons.report_rounded, 'label': 'Reports'},
    {'icon': Icons.message_rounded, 'label': 'Messaging'},
    {'icon': Icons.article_rounded, 'label': 'Content'},
    {'icon': Icons.analytics_rounded, 'label': 'Analytics'},
    {'icon': Icons.admin_panel_settings_rounded, 'label': 'Admin Users'},
    {'icon': Icons.settings_rounded, 'label': 'Settings'},
  ];

  @override
  Widget build(BuildContext context) {
    final isWideScreen = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: isWideScreen
          ? Row(
              children: [
                _buildSidebar(),
                Expanded(child: _buildContent()),
              ],
            )
          : _buildContent(),
      drawer: isWideScreen ? null : Drawer(child: _buildSidebar()),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 260,
      color: AppColors.darkBackground,
      child: Column(
        children: [
          // ── Logo ────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.home_work_rounded, color: AppColors.secondary, size: 22),
                ),
                const SizedBox(width: 12),
                Text('NaijaRent', style: AppTypography.headlineSmall.copyWith(color: Colors.white)),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                const Icon(Icons.shield_rounded, size: 14, color: AppColors.primaryLight),
                const SizedBox(width: 6),
                Text('Admin Panel', style: AppTypography.labelSmall.copyWith(color: AppColors.primaryLight)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Nav Items ──────────────────────────────
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _navItems.length,
              itemBuilder: (context, index) {
                final item = _navItems[index];
                final isSelected = _selectedNav == index;
                return Container(
                  margin: const EdgeInsets.only(bottom: 4),
                  child: ListTile(
                    dense: true,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    selected: isSelected,
                    selectedTileColor: AppColors.primary.withValues(alpha: 0.15),
                    leading: Icon(
                      item['icon'] as IconData,
                      size: 20,
                      color: isSelected ? AppColors.primaryLight : AppColors.darkTextTertiary,
                    ),
                    title: Text(
                      item['label'] as String,
                      style: AppTypography.bodySmall.copyWith(
                        color: isSelected ? AppColors.primaryLight : AppColors.darkTextSecondary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                    onTap: () => setState(() => _selectedNav = index),
                  ),
                );
              },
            ),
          ),

          // ── Admin User ──────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.primaryDark,
                  child: const Icon(Icons.person, size: 16, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Super Admin', style: AppTypography.labelSmall.copyWith(color: Colors.white)),
                      Text('admin@naijarent.com', style: AppTypography.labelSmall.copyWith(color: AppColors.darkTextTertiary, fontSize: 9)),
                    ],
                  ),
                ),
                const Icon(Icons.logout_rounded, size: 16, color: AppColors.darkTextTertiary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return switch (_selectedNav) {
      0 => _buildOverview(),
      1 => _buildUsersSection(),
      2 => _buildListingsSection(),
      3 => _buildVerificationSection(),
      _ => _buildPlaceholder(_navItems[_selectedNav]['label'] as String),
    };
  }

  Widget _buildOverview() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Dashboard Overview', style: AppTypography.headlineLarge),
                  Text('Welcome back, Admin', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download_rounded, size: 18),
                label: const Text('Export Report'),
              ),
            ],
          ).animate().fadeIn(duration: 400.ms),
          const SizedBox(height: 24),

          // KPI Cards
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _adminKpi('Total Users', '12,845', Icons.people_rounded, AppColors.primary, '+12%'),
              _adminKpi('Active Listings', '3,421', Icons.apartment_rounded, AppColors.info, '+8%'),
              _adminKpi('Rented This Month', '234', Icons.check_circle_rounded, AppColors.success, '+23%'),
              _adminKpi('Revenue (₦)', '₦8.4M', Icons.payments_rounded, AppColors.secondary, '+15%'),
              _adminKpi('New Signups', '156', Icons.person_add_rounded, Color(0xFF7B1FA2), '+5%'),
              _adminKpi('Pending Verification', '28', Icons.pending_rounded, AppColors.warning, '-3%'),
            ],
          ).animate(delay: 200.ms).fadeIn(duration: 400.ms),

          const SizedBox(height: 32),

          // Charts placeholder
          Row(
            children: [
              Expanded(child: _chartPlaceholder('User Signups (30 Days)', 300)),
              const SizedBox(width: 16),
              Expanded(child: _chartPlaceholder('Revenue Trend', 300)),
            ],
          ).animate(delay: 400.ms).fadeIn(duration: 400.ms),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(child: _chartPlaceholder('Listings by State', 250)),
              const SizedBox(width: 16),
              Expanded(child: _chartPlaceholder('User Distribution', 250)),
            ],
          ),

          const SizedBox(height: 32),

          // Recent Activity
          Text('Recent Activity', style: AppTypography.headlineSmall),
          const SizedBox(height: 12),
          ...List.generate(5, (i) {
            final activities = [
              'New landlord registration: Adeleke Properties',
              'Listing flagged: "Luxury Duplex VI" — suspicious pricing',
              'Payment received: ₦350,000 (agency fee)',
              'Verification approved: Chioma Nwosu (Tenant ID)',
              'Dispute filed: Property #2847 — misleading photos',
            ];
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                children: [
                  Icon(Icons.circle, size: 8, color: [AppColors.info, AppColors.warning, AppColors.success, AppColors.primary, AppColors.error][i]),
                  const SizedBox(width: 12),
                  Expanded(child: Text(activities[i], style: AppTypography.bodySmall)),
                  Text('${i + 1}h ago', style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiary)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _adminKpi(String label, String value, IconData icon, Color color, String trend) {
    final isPositive = trend.startsWith('+');
    return Container(
      width: 200,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: color),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: (isPositive ? AppColors.success : AppColors.error).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  trend,
                  style: AppTypography.labelSmall.copyWith(
                    color: isPositive ? AppColors.success : AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(value, style: AppTypography.headlineLarge),
          const SizedBox(height: 4),
          Text(label, style: AppTypography.labelMedium.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _chartPlaceholder(String title, double height) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.titleMedium),
          const Spacer(),
          Center(
            child: Icon(Icons.bar_chart_rounded, size: 64, color: AppColors.textTertiary.withValues(alpha: 0.3)),
          ),
          Center(
            child: Text('Chart (fl_chart)', style: AppTypography.bodySmall.copyWith(color: AppColors.textTertiary)),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildUsersSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('User Management', style: AppTypography.headlineLarge),
          const SizedBox(height: 24),
          // Search + filters
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search users...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              DropdownButton<String>(
                hint: const Text('Role'),
                items: ['All', 'Tenant', 'Landlord'].map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                onChanged: (_) {},
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Users table
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider),
            ),
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(AppColors.surfaceVariant),
              columns: const [
                DataColumn(label: Text('Name')),
                DataColumn(label: Text('Email')),
                DataColumn(label: Text('Role')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Actions')),
              ],
              rows: List.generate(5, (i) {
                final names = ['Adewale Johnson', 'Chioma Nwosu', 'Ibrahim Musa', 'Grace Okafor', 'Peter Dami'];
                final roles = ['Tenant', 'Landlord', 'Tenant', 'Tenant', 'Landlord'];
                final statuses = ['Verified', 'Pending', 'Verified', 'Suspended', 'Verified'];
                return DataRow(cells: [
                  DataCell(Text(names[i])),
                  DataCell(Text('${names[i].split(' ')[0].toLowerCase()}@email.com')),
                  DataCell(Text(roles[i])),
                  DataCell(Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: (statuses[i] == 'Verified' ? AppColors.success : statuses[i] == 'Pending' ? AppColors.warning : AppColors.error).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(statuses[i], style: TextStyle(fontSize: 12, color: statuses[i] == 'Verified' ? AppColors.success : statuses[i] == 'Pending' ? AppColors.warning : AppColors.error)),
                  )),
                  DataCell(Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.visibility_rounded, size: 18), onPressed: () {}),
                      IconButton(icon: const Icon(Icons.edit_rounded, size: 18), onPressed: () {}),
                    ],
                  )),
                ]);
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListingsSection() {
    return _buildPlaceholder('Listings Management');
  }

  Widget _buildVerificationSection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Verification Queue', style: AppTypography.headlineLarge),
          const SizedBox(height: 8),
          Text('Review pending ID and document submissions', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 24),
          ...List.generate(4, (i) {
            final items = [
              {'name': 'Adewale Johnson', 'type': 'National ID (NIN)', 'role': 'Tenant', 'submitted': '2h ago'},
              {'name': 'Felicia Adamu', 'type': 'Ownership Document', 'role': 'Landlord', 'submitted': '5h ago'},
              {'name': 'Chinedu Obi', 'type': "Driver's Licence", 'role': 'Tenant', 'submitted': '1d ago'},
              {'name': 'Yusuf Bello', 'type': "Voter's Card", 'role': 'Tenant', 'submitted': '2d ago'},
            ];
            final item = items[i];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.divider),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.description_rounded, color: AppColors.textTertiary),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['name']!, style: AppTypography.titleMedium),
                        Text('${item['type']} • ${item['role']}', style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary)),
                        Text('Submitted ${item['submitted']}', style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiary)),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.success, padding: const EdgeInsets.symmetric(horizontal: 16)),
                    child: const Text('Approve', style: TextStyle(fontSize: 12)),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(foregroundColor: AppColors.error, side: const BorderSide(color: AppColors.error), padding: const EdgeInsets.symmetric(horizontal: 16)),
                    child: const Text('Reject', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPlaceholder(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.construction_rounded, size: 64, color: AppColors.textTertiary.withValues(alpha: 0.4)),
          const SizedBox(height: 16),
          Text(title, style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('This section is under development', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
