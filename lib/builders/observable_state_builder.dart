import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_melhorando_builder/controllers/state_observable.dart';

class ObservableStateBuilder<T> extends StatefulWidget {
  final StateObservable<T> stateObservable;
  final Widget Function(BuildContext context, T state, Widget? child) builder;
  final bool Function(T oldState, T newState)? buildWhen;
  final Widget? child;

  const ObservableStateBuilder({super.key, required this.stateObservable, required this.builder, this.buildWhen, this.child});

  @override
  State<ObservableStateBuilder<T>> createState() => _ObservableStateBuilderState<T>();
}

class _ObservableStateBuilderState<T> extends State<ObservableStateBuilder<T>> {
  late T state;
  @override
  initState() {
    state = widget.stateObservable.state;
    widget.stateObservable.addListener(callback);
    super.initState();
  }

  @override
  dispose() {
    widget.stateObservable.removeListener(callback);
    super.dispose();
  }

  void callback() {
    state = widget.stateObservable.state;
    setState(() {});
  }

  bool shouldRebuild() {
    if (widget.buildWhen != null) {
      return widget.buildWhen!(state, widget.stateObservable.state);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, state, widget.child);
  }
}
