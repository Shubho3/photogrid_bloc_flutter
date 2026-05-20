import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/bloc/login/login_bloc.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/photo_detail/presentation/bloc/photo_detail_bloc.dart';
import '../../features/photo_detail/presentation/bloc/photo_detail_event.dart';
import '../../features/photo_detail/presentation/pages/photo_detail_page.dart';
import '../../features/photos/presentation/bloc/photos_bloc.dart';
import '../../features/photos/presentation/bloc/photos_event.dart';
import '../../features/photos/presentation/pages/photo_grid_page.dart';
import '../../features/session/presentation/bloc/session_bloc.dart';
import '../../features/session/presentation/bloc/session_state.dart';
import '../di/injection.dart';
import 'go_router_refresh_stream.dart';
import 'route_paths.dart';

GoRouter buildRouter(SessionBloc sessionBloc) {
  return GoRouter(
    initialLocation: RoutePaths.splash,
    refreshListenable: GoRouterRefreshStream(sessionBloc.stream),
    redirect: (context, state) {
      final session = sessionBloc.state;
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
          create: (_) => getIt<LoginBloc>(),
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
                create: (_) => getIt<PhotoDetailBloc>()
                  ..add(PhotoDetailEvent.requested(id)),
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
