import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../core/routing/app_routes.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../providers/admin_providers.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';

class AdminDashboard extends ConsumerWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final statsAsync = ref.watch(statsProvider);
    final auditLogsAsync = ref.watch(auditLogsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminTitle, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
        backgroundColor: Colors.transparent,
      ),
      body: BotanicalBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(l10n.adminStatsTitle),
              const SizedBox(height: 16),
              statsAsync.when(
                data: (stats) => Row(
                  children: [
                    Expanded(child: _buildStatCard(l10n.adminPlants, stats['plants'].toString(), Icons.spa_rounded)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildStatCard(l10n.adminDiseases, stats['diseases'].toString(), Icons.bug_report_rounded)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildStatCard(l10n.adminSessions, stats['sessions'].toString(), Icons.analytics_rounded)),
                  ],
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('خطأ في تحميل الإحصائيات: $e'),
              ),
              const SizedBox(height: 32),
              _buildSectionTitle(l10n.adminRecentLogs),
              const SizedBox(height: 16),
              auditLogsAsync.when(
                data: (logs) => logs.isEmpty 
                  ? Center(child: Text(l10n.adminNoActivities))
                  : ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: logs.length > 10 ? 10 : logs.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final log = logs[index];
                        return _buildAuditCard(log);
                      },
                    ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('خطأ في تحميل السجلات: $e'),
              ),
              const SizedBox(height: 32),
              _buildSectionTitle(l10n.adminQuickActions),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 2.5,
                children: [
                  _buildActionButton(
                    l10n.adminAddPlant, 
                    Icons.add_circle_outline_rounded,
                    () => GoRouter.of(context).push(AppRoutes.addPlant),
                  ),
                  _buildActionButton(
                    l10n.adminAddDisease, 
                    Icons.add_moderator_rounded,
                    () => GoRouter.of(context).push(AppRoutes.addDisease),
                  ),
                  _buildActionButton(
                    l10n.adminAddPrevention, 
                    Icons.shield_rounded,
                    () => GoRouter.of(context).push(AppRoutes.addPrevention),
                  ),
                  _buildActionButton(
                    l10n.adminAddMedication, 
                    Icons.medical_services_rounded,
                    () => GoRouter.of(context).push(AppRoutes.addMedicine),
                  ),
                  _buildActionButton(
                    'إدارة النباتات', 
                    Icons.settings_suggest_rounded,
                    () => GoRouter.of(context).push('${AppRoutes.manageContent}/plants'),
                  ),
                  _buildActionButton(
                    'إدارة الأمراض', 
                    Icons.settings_suggest_rounded,
                    () => GoRouter.of(context).push('${AppRoutes.manageContent}/diseases'),
                  ),
                   _buildActionButton(
                    'إدارة الأدوية', 
                    Icons.settings_suggest_rounded,
                    () => GoRouter.of(context).push('${AppRoutes.manageContent}/medicines'),
                  ),
                  _buildActionButton(l10n.adminManageUsers, Icons.people_outline_rounded, () {}),
                  _buildActionButton(l10n.adminSystemLogs, Icons.terminal_rounded, () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.forestGreen,
        letterSpacing: -0.5,
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.botanicalGreen.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: AppColors.forestGreen.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.botanicalGreen, size: 24),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.forestGreen)),
          Text(label, style: TextStyle(fontSize: 12, color: AppColors.forestGreen.withValues(alpha: 0.5))),
        ],
      ),
    );
  }

  Widget _buildAuditCard(dynamic log) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getActionColor(log.action).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(_getActionIcon(log.action), color: _getActionColor(log.action), size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_translateAction(log.action)} في ${log.tableName}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.forestGreen),
                ),
                Text(
                  'المعرف: ${log.recordId}',
                  style: TextStyle(fontSize: 12, color: AppColors.forestGreen.withValues(alpha: 0.5)),
                ),
              ],
            ),
          ),
          Text(
            DateFormat('HH:mm').format(log.timestamp),
            style: TextStyle(fontSize: 12, color: AppColors.forestGreen.withValues(alpha: 0.4)),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onPressed) {
    return AnimatedPressable(
      onPressed: onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.forestGreen,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Color _getActionColor(String action) {
    switch (action.toUpperCase()) {
      case 'CREATE': return Colors.green;
      case 'UPDATE': return Colors.blue;
      case 'DELETE': return Colors.red;
      default: return Colors.grey;
    }
  }

  IconData _getActionIcon(String action) {
    switch (action.toUpperCase()) {
      case 'CREATE': return Icons.add_rounded;
      case 'UPDATE': return Icons.edit_rounded;
      case 'DELETE': return Icons.delete_outline_rounded;
      default: return Icons.info_outline_rounded;
    }
  }

  String _translateAction(String action) {
    switch (action.toUpperCase()) {
      case 'CREATE': return 'إضافة';
      case 'UPDATE': return 'تعديل';
      case 'DELETE': return 'حذف';
      default: return action;
    }
  }
}
