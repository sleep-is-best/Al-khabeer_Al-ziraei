import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../providers/diagnosis_providers.dart';
import 'diagnosis_results_page.dart';

class DiagnosePage extends ConsumerStatefulWidget {
  const DiagnosePage({super.key});

  @override
  ConsumerState<DiagnosePage> createState() => _DiagnosePageState();
}

class _DiagnosePageState extends ConsumerState<DiagnosePage> with SingleTickerProviderStateMixin {
  late AnimationController _scannerController;

  @override
  void initState() {
    super.initState();
    _scannerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLostData();
    });
  }

  Future<void> _checkLostData() async {
    final imageService = ref.read(imageServiceProvider);
    final lostImage = await imageService.retrieveLostData();
    if (lostImage != null && mounted) {
      _handleImage(lostImage);
    }
  }

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }

  Future<void> _handleImage(File file) async {
    final session = await ref.read(diagnosisControllerProvider.notifier).diagnose(file);
    if (session != null && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DiagnosisResultsPage(session: session),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final imageService = ref.watch(imageServiceProvider);
    final diagnosisState = ref.watch(diagnosisControllerProvider);
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.navDiagnose, 
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BotanicalBackground(
        child: Column(
          children: [
            const Spacer(flex: 3),
            _FadeInDelayed(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _ScannerAnimation(
                    controller: _scannerController,
                    isAnalyzing: diagnosisState.isLoading,
                  ),
                  if (diagnosisState.isLoading)
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: const Duration(milliseconds: 500),
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface.withValues(alpha: 0.9),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: theme.colorScheme.primary.withValues(alpha: 0.2), 
                                  blurRadius: 30,
                                  spreadRadius: 10,
                                ),
                              ],
                            ),
                            child: CircularProgressIndicator(
                              color: theme.colorScheme.primary,
                              strokeWidth: 4,
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: _FadeInDelayed(
                delay: const Duration(milliseconds: 300),
                child: Column(
                  children: [
                    Text(
                      diagnosisState.isLoading ? l10n.diagnoseAnalyzingTitle : l10n.diagnoseCaptureTitle,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      diagnosisState.isLoading 
                        ? l10n.diagnoseAnalyzingBody
                        : l10n.diagnoseCaptureBody,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(flex: 4),
            _FadeInDelayed(
              delay: const Duration(milliseconds: 500),
              child: Container(
                padding: EdgeInsets.fromLTRB(24, 32, 24, MediaQuery.of(context).padding.bottom + 32),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: theme.brightness == Brightness.dark ? 0.4 : 0.06),
                      blurRadius: 40,
                      offset: const Offset(0, -10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    AnimatedPressable(
                      onPressed: diagnosisState.isLoading 
                        ? null 
                        : () async {
                            final image = await imageService.pickImage(ImageSource.camera);
                            if (image != null) {
                              _handleImage(File(image.path));
                            }
                          },
                      child: Container(
                        width: double.infinity,
                        height: 68,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              theme.colorScheme.primary,
                              theme.colorScheme.primary.withValues(alpha: 0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: theme.colorScheme.primary.withValues(alpha: 0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.camera_alt_rounded, color: theme.colorScheme.onPrimary, size: 24),
                            const SizedBox(width: 16),
                            Text(
                              l10n.diagnoseActionCapture,
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary, 
                                fontWeight: FontWeight.bold, 
                                fontSize: 18,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    AnimatedPressable(
                      onPressed: diagnosisState.isLoading 
                        ? null 
                        : () async {
                            final image = await imageService.pickImage(ImageSource.gallery);
                            if (image != null) {
                              _handleImage(File(image.path));
                            }
                          },
                      child: Container(
                        width: double.infinity,
                        height: 68,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.15)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.photo_library_rounded, color: theme.colorScheme.primary, size: 24),
                            const SizedBox(width: 16),
                            Text(
                              l10n.diagnoseActionGallery,
                              style: TextStyle(
                                color: theme.colorScheme.primary, 
                                fontWeight: FontWeight.bold, 
                                fontSize: 18,
                                letterSpacing: 0.5,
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
          ],
        ),
      ),
    );
  }
}

class _ScannerAnimation extends StatelessWidget {
  final Animation<double> controller;
  final bool isAnalyzing;

  const _ScannerAnimation({required this.controller, required this.isAnalyzing});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      width: 300,
      height: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(56),
        border: Border.all(color: primary.withValues(alpha: 0.08)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Inner box
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              color: primary.withValues(alpha: isAnalyzing ? 0.08 : 0.04),
              borderRadius: BorderRadius.circular(44),
              border: Border.all(
                color: primary.withValues(alpha: isAnalyzing ? 0.2 : 0.1), 
                width: 2,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.eco_rounded,
                size: 160,
                color: primary.withValues(alpha: isAnalyzing ? 0.4 : 0.15),
              ),
            ),
          ),
          
          // Digital Grid
          Opacity(
            opacity: isAnalyzing ? 0.15 : 0.08,
            child: CustomPaint(
              size: const Size(220, 220),
              painter: _GridPainter(color: primary),
            ),
          ),
          
          // Scanner line
          AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              return Positioned(
                top: 40 + (controller.value * 220),
                left: 40,
                right: 40,
                child: Column(
                  children: [
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primary.withValues(alpha: 0),
                            primary,
                            primary.withValues(alpha: 0),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: primary.withValues(alpha: 0.6),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                    if (isAnalyzing)
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.0, end: 1.0),
                        duration: const Duration(milliseconds: 300),
                        builder: (context, value, child) {
                          return Container(
                            height: 80 * value,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  primary.withValues(alpha: 0.4 * value),
                                  primary.withValues(alpha: 0),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              );
            },
          ),
          
          // Technical indicators
          ..._buildCorners(primary, isAnalyzing),
        ],
      ),
    );
  }

  List<Widget> _buildCorners(Color color, bool isAnalyzing) {
    const double size = 48;
    const double thickness = 4;
    final alpha = isAnalyzing ? 0.8 : 0.4;
    
    return [
      Positioned(top: 0, left: 0, child: _Corner(size, thickness, color.withValues(alpha: alpha), isTop: true, isLeft: true)),
      Positioned(top: 0, right: 0, child: _Corner(size, thickness, color.withValues(alpha: alpha), isTop: true, isLeft: false)),
      Positioned(bottom: 0, left: 0, child: _Corner(size, thickness, color.withValues(alpha: alpha), isTop: false, isLeft: true)),
      Positioned(bottom: 0, right: 0, child: _Corner(size, thickness, color.withValues(alpha: alpha), isTop: false, isLeft: false)),
    ];
  }
}

class _GridPainter extends CustomPainter {
  final Color color;
  _GridPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    for (double i = 0; i <= size.width; i += 20) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i <= size.height; i += 20) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _Corner extends StatelessWidget {
  final double size;
  final double thickness;
  final Color color;
  final bool isTop;
  final bool isLeft;

  const _Corner(this.size, this.thickness, this.color, {required this.isTop, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        border: Border(
          top: isTop ? BorderSide(color: color, width: thickness) : BorderSide.none,
          bottom: !isTop ? BorderSide(color: color, width: thickness) : BorderSide.none,
          left: isLeft ? BorderSide(color: color, width: thickness) : BorderSide.none,
          right: !isLeft ? BorderSide(color: color, width: thickness) : BorderSide.none,
        ),
      ),
    );
  }
}

class _FadeInDelayed extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const _FadeInDelayed({required this.child, this.delay = Duration.zero});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 30 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }
}
