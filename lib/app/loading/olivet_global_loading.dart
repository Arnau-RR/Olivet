import 'package:material_ui/material_ui.dart';
import 'package:olivet/app/loading/olivet_loading.dart';

import 'olivet_loading_controller.dart';

class OlivetGlobalLoading extends StatelessWidget {
  final Widget child;

  const OlivetGlobalLoading({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: OlivetLoadingController.listenable,
      builder: (context, isLoading, _) {
        return Stack(
          fit: StackFit.expand,
          children: [
            child,

            Positioned.fill(
              child: IgnorePointer(
                ignoring: !isLoading,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  child: isLoading
                      ? const _OlivetLoadingLayer(key: ValueKey('loading'))
                      : const SizedBox.shrink(key: ValueKey('empty')),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _OlivetLoadingLayer extends StatelessWidget {
  const _OlivetLoadingLayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xE6F4EFE6),
      child: const Center(
        child: OlivetLoading(width: 190, height: 190, repeat: true),
      ),
    );
  }
}
