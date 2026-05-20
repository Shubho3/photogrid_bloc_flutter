import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/session/bloc/session_cubit.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final SessionCubit _sessionCubit = getIt<SessionCubit>();
  late final _router = buildRouter(_sessionCubit);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SessionCubit>.value(
      value: _sessionCubit,
      child: MaterialApp.router(
        title: 'LauncherTest Flutter',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        routerConfig: _router,
      ),
    );
  }
}
