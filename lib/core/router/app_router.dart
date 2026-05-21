import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/login_cubit.dart';
import '../../features/auth/login_page.dart';
import '../../features/auth/splash_page.dart';
import '../../features/photo_detail/photo_detail_cubit.dart';
import '../../features/photo_detail/photo_detail_page.dart';
import '../../features/photos/photos_bloc.dart';
import '../../features/photos/photos_event.dart';
import '../../features/photos/photo_grid_page.dart';
import '../../features/session/session_cubit.dart';
import '../../features/session/session_state.dart';
import '../injection.dart';
import 'go_router_refresh_stream.dart';
import 'route_paths.dart';

GoRouter buildRouter(SessionCubit sessionCubit) {
  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: GoRouterRefreshStream(sessionCubit.stream),
    redirect: (context, state) {
      final session = sessionCubit.state;
      final loc = state.matchedLocation;

      if (loc == RoutePaths.splash) return null;

      final isLoggingIn = loc == RoutePaths.login;
      return switch (session) {
        SessionUnknown() => null,
        SessionUnauthenticated() when !isLoggingIn => RoutePaths.login,
        SessionAuthenticated() when isLoggingIn => RoutePaths.photos,
        _ => null,
      };
    },
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        builder: (_, _) => const SplashPage(),
      ),
      GoRoute(
        path: RoutePaths.login,
        builder: (_, _) => BlocProvider(
          create: (_) => getIt<LoginCubit>(),
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: RoutePaths.photos,
        builder: (_, _) => BlocProvider(
          create: (_) =>
              getIt<PhotosBloc>()..add(const PhotosEvent.started()),
          child: const PhotoGridPage(),
        ),
        routes: [
          GoRoute(
            path: RoutePaths.photoDetail,
            builder: (_, state) {
              final id = int.parse(state.pathParameters['id']!);
              return BlocProvider(
                create: (_) => getIt<PhotoDetailCubit>()..load(id),
                child: PhotoDetailPage(photoId: id),
              );
            },
          ),
        ],
      ),
    ],
    errorBuilder: (_, state) => Scaffold(
      body: Center(child: Text('Page not found: ${state.matchedLocation}')),
    ),
  );
}
