import 'package:flutter/material.dart';
import 'package:gerenciamento_estado_melhorando_builder/controllers/state_observable.dart';

class ObservableStateBuilder<T> extends StatefulWidget {
  final StateObservable<T> stateObservable;
  final Widget Function(BuildContext context, T state, Widget? child) builder;

  const ObservableStateBuilder({super.key, required this.stateObservable, required this.builder});

  @override
  State<ObservableStateBuilder> createState() => _ObservableStateBuilderState();
}

class _ObservableStateBuilderState extends State<ObservableStateBuilder> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
