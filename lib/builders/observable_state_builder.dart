import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_melhorando_builder/controllers/state_observable.dart';

class ObservableStateBuilder<T> extends StatefulWidget {
  final StateObservable<T> stateObservable;
  final Widget Function(BuildContext context, T state, Widget? child) builder;
  final Widget? child;

  const ObservableStateBuilder({super.key, required this.stateObservable, required this.builder, this.child});

  @override
  State<ObservableStateBuilder<T>> createState() => _ObservableStateBuilderState<T>();
}

class _ObservableStateBuilderState<T> extends State<ObservableStateBuilder<T>> {
  @override
  initState() {
    widget.stateObservable.addListener(callback);
    super.initState();
  }

  @override
  dispose() {
    widget.stateObservable.removeListener(callback);
    super.dispose();
  }

  void callback() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, widget.stateObservable.state, widget.child);
  }
}
