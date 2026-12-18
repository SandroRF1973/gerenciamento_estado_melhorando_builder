import 'package:gerenciamento_estado_melhorando_builder/contracts/observable_state.dart';
import 'package:gerenciamento_estado_melhorando_builder/controllers/change_state.dart';

class StateObservable<T> extends ChangeState implements ObservableState {
  T _state;

  @override
  T get state => _state;

  set state(T newState) {
    if (newState == _state) return;
    _state = newState;
    notifyCallback();
  }

  StateObservable(this._state);
}
