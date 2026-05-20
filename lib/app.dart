import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/session/presentation/bloc/session_bloc.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final SessionBloc _sessionBloc = getIt<SessionBloc>();
  late final _router = buildRouter(_sessionBloc);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SessionBloc>.value(
      value: _sessionBloc,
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
