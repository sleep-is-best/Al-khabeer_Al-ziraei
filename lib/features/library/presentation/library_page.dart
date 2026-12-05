import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_metrics.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../core/preferences/app_preferences.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/database/repositories/search_repository.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'plant_list_view.dart';
import 'disease_list_view.dart';
import 'medicine_list_view.dart';
import 'plant_details_page.dart';
import 'disease_details_page.dart';
import 'prevention_list_view.dart';
import 'medicine_details_page.dart';
import '../../../core/widgets/agricultural_card.dart';
import '../providers/library_providers.dart';

class LibraryPage extends ConsumerStatefulWidget {
  const LibraryPage({super.key});

  @override
  ConsumerState<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends ConsumerState<LibraryPage> {
  final TextEditingController _searchController = TextEditingController();
  List<SearchResult> _searchResults = [];
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onSearch(String query) async {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    final searchRepo = ref.read(searchRepositoryProvider);
    final results = await searchRepo.search(query);
    setState(() {
      _searchResults = results;
      _isSearching = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final isArabic = ref.watch(appPreferencesProvider).language == AppLanguage.arabic;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: BotanicalBackground(
        child: Column(
          children: [
            _buildSearchHeader(theme, colorScheme, l10n),
            Expanded(
              child: _isSearching
                  ? _buildSearchResults(l10n, colorScheme, isArabic)
                  : _buildCategoriesGrid(theme, colorScheme, isArabic, l10n),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesGrid(ThemeData theme, ColorScheme colorScheme, bool isArabic, AppLocalizations l10n) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 20, AppSpacing.lg, AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isArabic ? "استكشف المكتبة" : "Explore Library",
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.9,
            children: [
              _CategoryCard(
                title: isArabic ? "النباتات" : "Plants",
                count: ref.watch(plantListProvider).maybeWhen(data: (d) => d.length, orElse: () => 0),
                icon: Icons.spa_rounded,
                color: Colors.green,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PlantListView()),
                ),
              ),
              _CategoryCard(
                title: isArabic ? "الأمراض" : "Diseases",
                count: ref.watch(diseaseListProvider).maybeWhen(data: (d) => d.length, orElse: () => 0),
                icon: Icons.bug_report_rounded,
                color: Colors.red,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DiseaseListView()),
                ),
              ),
              _CategoryCard(
                title: isArabic ? "المبيدات" : "Pesticides",
                count: ref.watch(medicineListProvider).maybeWhen(data: (d) => d.length, orElse: () => 0),
                icon: Icons.medication_rounded,
                color: Colors.blue,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MedicineListView()),
                ),
              ),
              _CategoryCard(
                title: isArabic ? "الوقاية" : "Prevention",
                count: ref.watch(preventionListProvider).maybeWhen(data: (d) => d.length, orElse: () => 0),
                icon: Icons.shield_rounded,
                color: Colors.teal,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PreventionListView()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchHeader(ThemeData theme, ColorScheme colorScheme, AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        MediaQuery.of(context).padding.top + AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor.withValues(alpha: 0.8),
      ),
      child: TextField(
          controller: _searchController,
          onChanged: _onSearch,
          style: theme.textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: l10n.assistantHint, // Reusing similar key or generic hint
            prefixIcon: Icon(Icons.search_rounded, color: colorScheme.primary),
            suffixIcon: _isSearching
                ? IconButton(
                    icon: Icon(Icons.close_rounded, color: colorScheme.onSurface.withValues(alpha: 0.5)),
                    onPressed: () {
                      _searchController.clear();
                      _onSearch("");
                    },
                  )
                : null,
            filled: true,
            fillColor: colorScheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: colorScheme.outline.withValues(alpha: 0.1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: colorScheme.outline.withValues(alpha: 0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: colorScheme.primary.withValues(alpha: 0.5)),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          ),
        ),
      );
  }

  Widget _buildSearchResults(AppLocalizations l10n, ColorScheme colorScheme, bool isArabic) {
    if (_searchResults.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 80),
        child: AppEmptyState(
          icon: Icons.search_off_rounded,
          title: isArabic ? "لا توجد نتائج" : "No results found",
          message: isArabic 
            ? "لم نجد أي نباتات أو أمراض تطابق بحثك." 
            : "We couldn't find any plants or diseases matching your search.",
        ),
      );
    }

    final theme = Theme.of(context);

    return ListView.builder(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        MediaQuery.of(context).padding.top + 100,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      physics: const BouncingScrollPhysics(),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final result = _searchResults[index];
        return AgriculturalCard(
          index: index,
          title: isArabic ? result.name_ar : result.name_en,
          subtitle: result.scientific_name ?? (result.type == 'medicine' ? (isArabic ? 'مبيد' : 'Pesticide') : null),
          heroTag: result.type == 'plant' 
            ? 'plant_img_${result.id}' 
            : result.type == 'disease' 
              ? 'disease_img_${result.id}' 
              : 'medicine_img_${result.id}',
          icon: result.type == 'plant' 
            ? Icons.spa_rounded 
            : result.type == 'disease' 
              ? Icons.bug_report_rounded 
              : Icons.medication_rounded,
          color: result.type == 'plant' 
            ? Colors.green 
            : result.type == 'disease' 
              ? Colors.red 
              : Colors.blue,
          onTap: () async {
            if (result.type == 'plant') {
              final repo = ref.read(plantRepositoryProvider);
              final plant = await repo.getPlantById(result.id);
              if (plant != null && context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PlantDetailsPage(plant: plant)),
                );
              }
            } else if (result.type == 'disease') {
              final repo = ref.read(diseaseRepositoryProvider);
              final disease = await repo.getDiseaseById(result.id);
              if (disease != null && context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DiseaseDetailsPage(disease: disease)),
                );
              }
            } else if (result.type == 'medicine') {
              final repo = ref.read(medicineRepositoryProvider);
              final medicine = await repo.getMedicineById(result.id);
              if (medicine != null && context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MedicineDetailsPage(medicine: medicine)),
                );
              }
            }
          },
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;
  final int count;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedPressable(
      onPressed: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.05)),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -10,
              child: Icon(
                icon,
                size: 80,
                color: color.withValues(alpha: 0.05),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  const Spacer(),
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "$count items",
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FadeInSearchItem extends StatelessWidget {
  final Widget child;
  final int index;
  const _FadeInSearchItem({required this.child, required this.index});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index % 10) * 50),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 10 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }
}
