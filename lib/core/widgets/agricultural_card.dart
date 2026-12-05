import 'dart:io';
import 'package:flutter/material.dart';
import 'animated_pressable.dart';

class AgriculturalCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? imagePath;
  final IconData? icon;
  final Color? color;
  final VoidCallback onTap;
  final Widget? trailing;
  final Widget? bottom;
  final String? heroTag;
  final int index;

  const AgriculturalCard({
    super.key,
    required this.title,
    this.subtitle,
    this.imagePath,
    this.icon,
    this.color,
    required this.onTap,
    this.trailing,
    this.bottom,
    this.heroTag,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final primaryColor = color ?? colorScheme.primary;

    return _FadeInItem(
      index: index,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: AnimatedPressable(
          onPressed: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: primaryColor.withValues(alpha: 0.05)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: theme.brightness == Brightness.dark ? 0.3 : 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  _buildLeading(primaryColor),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                            fontSize: 18,
                            letterSpacing: -0.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            subtitle!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurface.withValues(alpha: 0.5),
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                        if (bottom != null) ...[
                          const SizedBox(height: 10),
                          bottom!,
                        ],
                      ],
                    ),
                  ),
                  trailing ?? Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: primaryColor.withValues(alpha: 0.05),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(width: 4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLeading(Color primaryColor) {
    final leading = Container(
      width: 85,
      height: 85,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: primaryColor.withValues(alpha: 0.05),
      ),
      child: _buildImageOrIcon(primaryColor),
    );

    if (heroTag != null) {
      return Hero(tag: heroTag!, child: leading);
    }
    return leading;
  }

  Widget _buildImageOrIcon(Color primaryColor) {
    if (imagePath != null && imagePath!.isNotEmpty) {
      if (imagePath!.startsWith('assets/') || !imagePath!.startsWith('/')) {
        // Assume asset if it starts with assets or doesn't look like an absolute path
        // In this app images are mostly assets or from Image.file
        // We check if file exists for safety if needed, but here we just branch.
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: imagePath!.startsWith('assets/') 
            ? Image.asset(imagePath!, fit: BoxFit.cover)
            : Image.file(File(imagePath!), fit: BoxFit.cover, errorBuilder: (_, __, ___) => _fallbackIcon(primaryColor)),
        );
      } else {
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.file(File(imagePath!), fit: BoxFit.cover, errorBuilder: (_, __, ___) => _fallbackIcon(primaryColor)),
        );
      }
    }
    return _fallbackIcon(primaryColor);
  }

  Widget _fallbackIcon(Color primaryColor) {
    return Icon(
      icon ?? Icons.image_not_supported_rounded,
      color: primaryColor.withValues(alpha: 0.3),
      size: 32,
    );
  }
}

class _FadeInItem extends StatelessWidget {
  final Widget child;
  final int index;
  const _FadeInItem({required this.child, required this.index});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index % 10) * 50),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 15 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }
}
