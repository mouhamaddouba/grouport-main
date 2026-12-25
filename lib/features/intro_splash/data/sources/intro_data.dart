import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:grouport/core/constants/const_assets.dart';

import '../../domain/dtos/intro_object.dart';

class IntroData {
  static List<IntroObject> getData() {
    return [
      IntroObject(
        icon: CoreIconAssets.intro1,
        title: locale.tr('intro_title_1'),
        subtitle: locale.tr('intro_sub_1'),
      ),
      IntroObject(
        icon: CoreIconAssets.intro2,
        title: locale.tr('intro_title_2'),
        subtitle: locale.tr('intro_sub_2'),
      ),
      IntroObject(
        icon: CoreIconAssets.intro3,
        title: locale.tr('intro_title_3'),
        subtitle: locale.tr('intro_sub_3'),
      ),
    ];
  }
}
