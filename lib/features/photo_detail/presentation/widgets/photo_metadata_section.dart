import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../photos/domain/entities/photo.dart';

class PhotoMetadataSection extends StatelessWidget {
  const PhotoMetadataSection({required this.photo, super.key});

  final Photo photo;

  Color? _parseAvgColor() {
    final hex = photo.avgColor.replaceAll('#', '');
    if (hex.length != 6) return null;
    final value = int.tryParse(hex, radix: 16);
    if (value == null) return null;
    return Color(0xFF000000 | value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final swatch = _parseAvgColor();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (photo.alt.isNotEmpty)
            Text(photo.alt, style: theme.textTheme.titleMedium),
          if (photo.alt.isNotEmpty) const SizedBox(height: 12),
          Text(
            photo.photographer,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.photographerLink,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          if (swatch != null)
            Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: swatch,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black12),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  photo.avgColor.toUpperCase(),
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          const SizedBox(height: 12),
          Text(
            '${photo.width} × ${photo.height} px',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
