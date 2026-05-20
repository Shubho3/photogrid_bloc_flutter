import 'package:flutter/material.dart';

import '../../../../core/widgets/shimmer_box.dart';

class PhotoDetailSkeleton extends StatelessWidget {
  const PhotoDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: ShimmerBox(borderRadius: 12),
          ),
          SizedBox(height: 16),
          ShimmerBox(height: 18, width: 220),
          SizedBox(height: 8),
          ShimmerBox(height: 14, width: 160),
          SizedBox(height: 24),
          ShimmerBox(height: 14, width: 140),
          SizedBox(height: 8),
          ShimmerBox(height: 14, width: 100),
        ],
      ),
    );
  }
}
