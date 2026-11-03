import 'package:bloc/bloc.dart';
import 'package:logging/logging.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  static final _log = Logger('bloc');

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    _log.finer('${bloc.runtimeType}: ${change.currentState.runtimeType} -> ${change.nextState.runtimeType}');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _log.warning('${bloc.runtimeType} error: ${error.runtimeType}', error, stackTrace);
    super.onError(bloc, error, stackTrace);
  }
}
