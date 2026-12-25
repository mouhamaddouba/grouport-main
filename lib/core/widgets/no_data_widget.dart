import 'package:grouport/core/motion/breathing.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

class NoDataWidget extends StatelessWidget {
  const NoDataWidget({super.key, required this.message, this.icon});

  final String message;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Breathing(
              child: Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: p.laneSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon ?? Icons.route_rounded,
                  color: p.lane,
                  size: 32,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
