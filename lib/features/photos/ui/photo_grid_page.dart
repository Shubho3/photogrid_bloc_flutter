import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/route_paths.dart';
import '../../../core/widgets/append_error_item.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_view.dart';
import '../../session/bloc/session_cubit.dart';
import '../bloc/photos_bloc.dart';
import '../bloc/photos_event.dart';
import '../bloc/photos_state.dart';
import 'widgets/photo_card.dart';
import 'widgets/photo_grid_skeleton.dart';

class PhotoGridPage extends StatefulWidget {
  const PhotoGridPage({super.key});

  @override
  State<PhotoGridPage> createState() => _PhotoGridPageState();
}

class _PhotoGridPageState extends State<PhotoGridPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final threshold = position.maxScrollExtent - 600;
    if (position.pixels >= threshold) {
      final bloc = context.read<PhotosBloc>();
      if (bloc.state.canLoadMore) {
        bloc.add(const PhotosEvent.nextPageRequested());
      }
    }
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<PhotosBloc>();
    bloc.add(const PhotosEvent.refreshRequested());
    await bloc.stream.firstWhere(
      (s) =>
          (s is PhotosLoaded && !s.isRefreshing) || s is PhotosFailure,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pexels'),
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
      body: BlocConsumer<PhotosBloc, PhotosState>(
        listenWhen: (a, b) =>
            b is PhotosLoaded &&
            b.appendError != null &&
            (a is! PhotosLoaded || a.appendError != b.appendError),
        listener: (context, state) {
          if (state is PhotosLoaded && state.appendError != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.appendError!),
                action: SnackBarAction(
                  label: 'Retry',
                  onPressed: () => context.read<PhotosBloc>().add(
                    const PhotosEvent.retryRequested(),
                  ),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return switch (state) {
            PhotosInitial() || PhotosLoading() => const PhotoGridSkeleton(),
            PhotosFailure(:final message) => ErrorView(
              message: message,
              onRetry: () => context.read<PhotosBloc>().add(
                const PhotosEvent.retryRequested(),
              ),
            ),
            PhotosLoaded(:final photos) when photos.isEmpty =>
              RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView(
                  children: const [SizedBox(height: 200), EmptyState()],
                ),
              ),
            PhotosLoaded() => RefreshIndicator(
              onRefresh: _onRefresh,
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(12),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                            childAspectRatio: 0.7,
                          ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final photo = state.photos[index];
                          return PhotoCard(
                            photo: photo,
                            onTap: () => context.push(
                              RoutePaths.photoDetailFor(photo.id),
                            ),
                          );
                        },
                        childCount: state.photos.length,
                      ),
                    ),
                  ),
                  if (state.isLoadingMore)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),
                  if (state.appendError != null)
                    SliverToBoxAdapter(
                      child: AppendErrorItem(
                        message: state.appendError!,
                        onRetry: () => context.read<PhotosBloc>().add(
                          const PhotosEvent.retryRequested(),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}
