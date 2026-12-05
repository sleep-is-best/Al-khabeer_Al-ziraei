import 'dart:io';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ResultView extends StatelessWidget {
  final String imagePath;
  final String diseaseName;
  final double confidence;
  final VoidCallback onReset;
  final VoidCallback onSave;

  const ResultView({
    super.key,
    required this.imagePath,
    required this.diseaseName,
    required this.confidence,
    required this.onReset,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final confidencePercent = (confidence * 100).toStringAsFixed(1);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.file(File(imagePath), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 32),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text(
                    "نتيجة التشخيص",
                    style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.naturalSage),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    diseaseName,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppColors.forestGreen,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ConfidenceIndicator(value: confidence),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("نسبة الثقة", style: TextStyle(color: AppColors.charcoal)),
                          Text(
                            "$confidencePercent%",
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.botanicalGreen,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onReset,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                    side: const BorderSide(color: AppColors.botanicalGreen),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text("إعادة الفحص", style: TextStyle(color: AppColors.botanicalGreen)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: onSave,
                  child: const Text("حفظ النتيجة"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConfidenceIndicator extends StatelessWidget {
  final double value;

  const _ConfidenceIndicator({required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 60,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: value,
            strokeWidth: 8,
            backgroundColor: AppColors.botanicalGreen.withValues(alpha: 0.1),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.botanicalGreen),
            strokeCap: StrokeCap.round,
          ),
          Center(
            child: Icon(
              value > 0.7 ? Icons.check_circle_rounded : Icons.info_rounded,
              color: AppColors.botanicalGreen,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
