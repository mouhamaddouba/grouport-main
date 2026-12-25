import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/theme/app_palette.dart';
import 'package:grouport/core/ui.dart';

import 'general_app_actions_button.dart';

class LoadingErrorWidget extends StatelessWidget {
  const LoadingErrorWidget({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, color: p.inkMuted, size: 40),
            const SizedBox(height: 12),
            Text(
              locale.tr(AppLocales.connectionErrorMessage),
              textAlign: TextAlign.center,
              style: context.text.bodyMedium,
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: 180,
              child: GeneralAppActionsButton(
                title: locale.tr(AppLocales.retry),
                onTap: onRetry,
                isOutLine: true,
                height: 48,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
