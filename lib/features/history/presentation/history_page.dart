import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/agricultural_card.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../core/models/diagnosis_history.dart';
import '../providers/history_providers.dart';
import '../../assistant/presentation/assistant_page.dart';
import '../../diagnosis/presentation/diagnosis_results_page.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final historyAsync = ref.watch(historyListProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            l10n.navHistory, 
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold, 
              color: colorScheme.onSurface,
            ),
          ),
          backgroundColor: Colors.transparent,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.dark 
                    ? Colors.white.withValues(alpha: 0.05) 
                    : Colors.black.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(16),
              ),
              child: TabBar(
                tabs: [
                  Tab(text: l10n.homeHistoryTitle),
                  Tab(text: l10n.navAssistant),
                ],
                indicator: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: colorScheme.primary,
                unselectedLabelColor: colorScheme.onSurface.withValues(alpha: 0.5),
                dividerColor: Colors.transparent,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
              ),
            ),
          ),
        ),
        body: BotanicalBackground(
          child: TabBarView(
            physics: const BouncingScrollPhysics(),
            children: [
              _DiagnosisHistoryList(
                historyAsync: historyAsync,
                l10n: l10n,
              ),
              const _ChatHistoryList(),
            ],
          ),
        ),
      ),
    );
  }
}

class _DiagnosisHistoryList extends StatelessWidget {
  final AsyncValue<List<DiagnosisSession>> historyAsync;
  final AppLocalizations l10n;

  const _DiagnosisHistoryList({
    required this.historyAsync,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return historyAsync.when(
      data: (history) => history.isEmpty
          ? AppEmptyState(
              icon: Icons.history_rounded,
              title: l10n.historyEmptyTitle,
              message: l10n.historyEmptyBody,
            )
          : ListView.builder(
              padding: EdgeInsets.fromLTRB(
                20, 
                MediaQuery.of(context).padding.top + 130, 
                20, 
                20
              ),
              physics: const BouncingScrollPhysics(),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];
                final topPrediction = item.predictions.isNotEmpty ? item.predictions.first : null;
                
                return AgriculturalCard(
                  index: index,
                  title: topPrediction?.diseaseName ?? 'Unknown Disease',
                  subtitle: l10n.formatDate(item.createdAt),
                  imagePath: item.imagePath,
                  heroTag: 'history_img_${item.id}',
                  icon: Icons.bug_report_rounded,
                  bottom: topPrediction != null 
                    ? _ConfidenceIndicator(confidence: topPrediction.confidence)
                    : null,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DiagnosisResultsPage(session: item)),
                    );
                  },
                );
              },
            ),
      loading: () => Center(child: CircularProgressIndicator(color: colorScheme.primary)),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }
}

class _ChatHistoryList extends ConsumerWidget {
  const _ChatHistoryList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final historyAsync = ref.watch(chatHistoryProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return historyAsync.when(
      data: (history) => history.isEmpty
          ? AppEmptyState(
              icon: Icons.chat_bubble_outline_rounded,
              title: l10n.assistantEmptyTitle,
              message: l10n.assistantEmptyBody,
            )
          : ListView.builder(
              padding: EdgeInsets.fromLTRB(
                20, 
                MediaQuery.of(context).padding.top + 130, 
                20, 
                20
              ),
              physics: const BouncingScrollPhysics(),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];
                return AgriculturalCard(
                  index: index,
                  title: item.title ?? 'New Conversation',
                  subtitle: l10n.formatDate(item.createdAt),
                  icon: Icons.chat_rounded,
                  color: colorScheme.secondary,
                  onTap: () {
                    ref.read(currentConversationIdProvider.notifier).state = item.id;
                    context.go('/assistant');
                  },
                );
              },
            ),
      loading: () => Center(child: CircularProgressIndicator(color: colorScheme.primary)),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }
}

class _ConfidenceIndicator extends StatelessWidget {
  final double confidence;
  const _ConfidenceIndicator({required this.confidence});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            '${(confidence * 100).toStringAsFixed(1)}%',
            style: TextStyle(
              color: colorScheme.primary, 
              fontWeight: FontWeight.bold, 
              fontSize: 10,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: confidence,
              backgroundColor: colorScheme.primary.withValues(alpha: 0.05),
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
              minHeight: 4,
            ),
          ),
        ),
      ],
    );
  }
}
