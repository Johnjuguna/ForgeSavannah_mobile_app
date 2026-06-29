/// lib/features/home/presentation/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../domain/dashboard_entity.dart';
import '../cubit/home_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().loadDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeError) {
              return _ErrorView(
                onRetry: () => context.read<HomeCubit>().loadDashboard(),
              );
            }
            final dashboard = (state as HomeLoaded).dashboard;
            return RefreshIndicator(
              onRefresh: () => context.read<HomeCubit>().loadDashboard(),
              child: ListView(
                padding: const EdgeInsets.all(AppDimensions.pagePaddingH),
                children: [
                  _Greeting(dashboard: dashboard),
                  const SizedBox(height: AppDimensions.spaceLg),
                  if (!dashboard.hasFacility)
                    const _NoFacilityBanner()
                  else
                    _StatsRow(dashboard: dashboard),
                  const SizedBox(height: AppDimensions.spaceXl),
                  _RoleShortcuts(role: dashboard.primaryRole),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.dashboard});
  final DashboardEntity dashboard;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, ${dashboard.fullName}',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppDimensions.spaceXs),
        Text(
          dashboard.hasFacility
              ? dashboard.facilityName ?? dashboard.facility!
              : 'No facility assigned',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _NoFacilityBanner extends StatelessWidget {
  const _NoFacilityBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.warningLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.business_outlined, color: AppColors.warning),
          const SizedBox(width: AppDimensions.spaceSm),
          const Expanded(
            child: Text(
              'No facility is assigned to your account yet. '
              'Contact your facility admin.',
              style: TextStyle(color: AppColors.warning, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.dashboard});
  final DashboardEntity dashboard;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.notifications_active_outlined,
            label: 'Pending alerts',
            value: dashboard.pendingAlerts?.toString() ?? '—',
            color: AppColors.danger,
          ),
        ),
        const SizedBox(width: AppDimensions.spaceMd),
        Expanded(
          child: _StatCard(
            icon: Icons.calendar_today_outlined,
            label: 'Visits today',
            value: dashboard.visitsToday?.toString() ?? '—',
            color: AppColors.primaryGreen,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceMd),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: AppDimensions.iconMd),
          const SizedBox(height: AppDimensions.spaceSm),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: AppDimensions.spaceXs),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleShortcuts extends StatelessWidget {
  const _RoleShortcuts({required this.role});
  final AppRole role;

  List<_ShortcutItem> get _items {
    switch (role) {
      case AppRole.receptionist:
        return const [
          _ShortcutItem(Icons.person_add_outlined, 'Register patient'),
          _ShortcutItem(Icons.search, 'Find patient'),
          _ShortcutItem(Icons.payments_outlined, 'Capture payment'),
        ];
      case AppRole.nurse:
        return const [
          _ShortcutItem(Icons.monitor_heart_outlined, 'Record vitals'),
          _ShortcutItem(Icons.warning_amber_outlined, 'Alert flags'),
        ];
      case AppRole.physician:
        return const [
          _ShortcutItem(Icons.medical_services_outlined, 'My encounters'),
          _ShortcutItem(Icons.science_outlined, 'Chronic register'),
        ];
      case AppRole.facilityAdmin:
        return const [
          _ShortcutItem(Icons.apartment_outlined, 'Facility settings'),
          _ShortcutItem(Icons.bar_chart_outlined, 'Reports'),
        ];
      case AppRole.patient:
      case AppRole.unknown:
        return const [
          _ShortcutItem(Icons.folder_shared_outlined, 'My records'),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick actions', style: theme.textTheme.titleMedium),
        const SizedBox(height: AppDimensions.spaceMd),
        ..._items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.spaceSm),
            child: ListTile(
              tileColor: Theme.of(context).colorScheme.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              leading: Icon(item.icon),
              title: Text(item.label),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ),
        ),
      ],
    );
  }
}

class _ShortcutItem {
  const _ShortcutItem(this.icon, this.label);
  final IconData icon;
  final String label;
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceLg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline,
                size: AppDimensions.iconXl, color: AppColors.danger),
            const SizedBox(height: AppDimensions.spaceMd),
            const Text("Couldn't load your dashboard"),
            const SizedBox(height: AppDimensions.spaceMd),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
