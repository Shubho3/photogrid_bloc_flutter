import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/bloc/login_cubit.dart';
import '../../features/auth/ui/login_page.dart';
import '../../features/auth/ui/splash_page.dart';
import '../../features/photo_detail/bloc/photo_detail_cubit.dart';
import '../../features/photo_detail/ui/photo_detail_page.dart';
import '../../features/photos/bloc/photos_bloc.dart';
import '../../features/photos/bloc/photos_event.dart';
import '../../features/photos/ui/photo_grid_page.dart';
import '../../features/session/bloc/session_cubit.dart';
import '../../features/session/bloc/session_state.dart';
import '../di/injection.dart';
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
