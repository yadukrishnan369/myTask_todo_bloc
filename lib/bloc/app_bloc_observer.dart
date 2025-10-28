import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  // event is added to any Bloc
  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    if (kDebugMode) {
      print("EVENT: ${bloc.runtimeType} -> $event");
    }
  }

  // Bloc state changes
  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    if (kDebugMode) {
      print("STATE CHANGE: ${bloc.runtimeType} -> $change");
    }
  }

  // error happens inside any Bloc
  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    if (kDebugMode) {
      print("ERROR in ${bloc.runtimeType} -> $error");
      super.onError(bloc, error, stackTrace);
    }
  }

  // transition happens oldState replace using event to newState
  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    if (kDebugMode) {
      print("TRANSITION: ${bloc.runtimeType} -> $transition");
    }
  }
}
