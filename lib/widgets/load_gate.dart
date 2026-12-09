import 'package:flutter/cupertino.dart';

import 'loading_view.dart';
import 'state_message.dart';

/// Loads data when first shown, with the loading and error states. Data that is
/// already there stays on screen while it refreshes.
class LoadGate extends StatefulWidget {
  const LoadGate({
    super.key,
    required this.load,
    required this.hasData,
    required this.errorTitle,
    required this.builder,
    this.height,
  });

  final Future<void> Function() load;
  final bool Function() hasData;
  final String errorTitle;
  final WidgetBuilder builder;

  /// Needed inside a scroll view, where there is no height to fill.
  final double? height;

  @override
  State<LoadGate> createState() => _LoadGateState();
}

class _LoadGateState extends State<LoadGate> {
  bool _hasFailed = false;

  @override
  void initState() {
    super.initState();
    // After the first frame, because loading may notify listeners.
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    if (!mounted) return;
    setState(() => _hasFailed = false);
    try {
      await widget.load();
    } catch (_) {
      if (mounted) setState(() => _hasFailed = true);
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (widget.hasData()) return widget.builder(context);

    return SizedBox(
      height: widget.height,
      child: _hasFailed
          ? StateMessage(
              icon: CupertinoIcons.wifi_exclamationmark,
              title: widget.errorTitle,
              message: 'Check your connection and try again.',
              actionLabel: 'Try again',
              onAction: _load,
            )
          : const LoadingView(),
    );
  }
}
