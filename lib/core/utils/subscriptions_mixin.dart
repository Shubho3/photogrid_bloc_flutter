import 'dart:async';

import 'package:bloc/bloc.dart';

mixin SubscriptionsMixin<S> on BlocBase<S> {
  final Set<StreamSubscription<dynamic>> _subs = {};

  void addSubscription(StreamSubscription<dynamic> sub) => _subs.add(sub);

  Future<void> cancelSubscriptions() async {
    for (final s in _subs) {
      await s.cancel();
    }
    _subs.clear();
  }

  @override
  Future<void> close() async {
    await cancelSubscriptions();
    await super.close();
  }
}
