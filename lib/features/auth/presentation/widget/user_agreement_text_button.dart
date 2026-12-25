import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_localization_keys.dart';
import 'package:grouport/core/ui.dart';

class UserAgreementTextButton extends StatelessWidget {
  const UserAgreementTextButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Text(
        locale.tr(AppLocales.userAgreement),
        style: context.text.bodySmall,
        textAlign: TextAlign.center,
      ),
    );
  }
}

extension on BuildContext {
  TextTheme get text => Theme.of(this).textTheme;
}
