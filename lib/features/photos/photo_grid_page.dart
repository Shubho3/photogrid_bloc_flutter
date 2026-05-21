import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/route_paths.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/error_view.dart';
import '../session/session_cubit.dart';
import 'photo_card.dart';
import 'photo_grid_skeleton.dart';
import 'photos_bloc.dart';
import 'photos_event.dart';
import 'photos_state.dart';

class PhotoGridPage extends StatelessWidget {
  const PhotoGridPage({super.key});

  Future<void> _onRefresh(BuildContext context) async {
    final bloc = context.read<PhotosBloc>();
    bloc.add(const PhotosEvent.refreshRequested());
    await bloc.stream.firstWhere(
      (s) => s is PhotosLoaded || s is PhotosFailure,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pexels Curated'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<SessionCubit>().logout();
            },
          ),
        ],
      ),
      body: BlocBuilder<PhotosBloc, PhotosState>(
        builder: (context, state) {
          return switch (state) {
            PhotosInitial() || PhotosLoading() => const PhotoGridSkeleton(),
            PhotosFailure(:final message) => ErrorView(
                message: message,
                onRetry: () => context.read<PhotosBloc>().add(
                      const PhotosEvent.retryRequested(),
                    ),
              ),
            PhotosLoaded(:final photos) when photos.isEmpty => RefreshIndicator(
                onRefresh: () => _onRefresh(context),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [SizedBox(height: 200), EmptyState()],
                ),
              ),
            PhotosLoaded(:final photos) => RefreshIndicator(
                onRefresh: () => _onRefresh(context),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: photos.length,
                  itemBuilder: (context, index) {
                    final photo = photos[index];
                    return PhotoCard(
                      photo: photo,
                      onTap: () => context.push(
                        RoutePaths.photoDetailFor(photo.id),
                      ),
                    );
                  },
                ),
              ),
          };
        },
      ),
    );
  }
}
