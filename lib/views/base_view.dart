import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../locator.dart';
import '../provider/base_provider.dart';

/// A base widget that wires a [ChangeNotifier]-based ViewModel (T) into the widget tree.
///
/// Usage:
/// ```dart
/// BaseView<LoginViewModel>(
///   onModelReady: (model) => model.init(),
///   builder: (context, model, child) => YourWidget(model),
/// )
/// ```
class BaseView<T extends BaseProvider> extends StatefulWidget {
  final Widget Function(BuildContext context, T model, Widget? child) builder;

  /// Optional function called after the model is initialized.
  final void Function(T model)? onModelReady;

  /// Optional function called when the widget is disposed.
  final void Function(T model)? onDispose;

  /// Optional override for the model (useful in tests).
  final T? overrideModel;

  const BaseView({super.key, required this.builder, this.onModelReady, this.onDispose, this.overrideModel});

  @override
  State<BaseView<T>> createState() => _BaseViewState<T>();
}

class _BaseViewState<T extends BaseProvider> extends State<BaseView<T>> {
  late final T _model;

  @override
  void initState() {
    super.initState();
    _model = widget.overrideModel ?? locator<T>();
    widget.onModelReady?.call(_model);
  }

  @override
  void dispose() {
    widget.onDispose?.call(_model);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>.value(value: _model, child: Consumer<T>(builder: widget.builder));
  }
}
