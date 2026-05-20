import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../bloc/photo_detail_bloc.dart';
import '../bloc/photo_detail_event.dart';
import '../bloc/photo_detail_state.dart';
import '../widgets/photo_detail_skeleton.dart';
import '../widgets/photo_metadata_section.dart';

class PhotoDetailPage extends StatelessWidget {
  const PhotoDetailPage({required this.photoId, super.key});

  final int photoId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Photo')),
      body: BlocBuilder<PhotoDetailBloc, PhotoDetailState>(
        builder: (context, state) {
          return switch (state) {
            PhotoDetailLoading() => const PhotoDetailSkeleton(),
            PhotoDetailFailure(:final message) => ErrorView(
              message: message,
              onRetry: () => context.read<PhotoDetailBloc>().add(
                const PhotoDetailEvent.retried(),
              ),
            ),
            PhotoDetailSuccess(:final photo) => SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AspectRatio(
                    aspectRatio: photo.aspectRatio,
                    child: CachedNetworkImage(
                      imageUrl: photo.fullUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => const ShimmerBox(borderRadius: 0),
                      errorWidget: (_, _, _) =>
                          const ColoredBox(color: Color(0xFFEEEEEE)),
                    ),
                  ),
                  PhotoMetadataSection(photo: photo),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}
