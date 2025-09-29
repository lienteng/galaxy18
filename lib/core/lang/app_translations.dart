import 'package:get/get.dart';
import 'language/en.dart';
import 'language/lo.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUs,
        'lo_LA': loLA,
      };
}
