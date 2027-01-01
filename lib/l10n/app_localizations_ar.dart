// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get app => 'استغفاري';

  @override
  String get home => 'الرئيسية';

  @override
  String get calendar => 'التقويم';

  @override
  String get stats => 'الإحصائيات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get today => 'إجمالي استغفار اليوم';

  @override
  String get log => 'سجل استغفارك';

  @override
  String get month => 'إجمالي الشهر';

  @override
  String get active => 'أيام نشطة';

  @override
  String get recent => 'آخر الأنشطة';

  @override
  String get empty => 'لم تسجل شيئًا بعد';

  @override
  String get amount => 'العدد';

  @override
  String get invalid => 'أدخل عددًا من 1 إلى 1,000,000';

  @override
  String get save => 'حفظ';

  @override
  String get failed => 'تعذر الحفظ، حاول مجددًا';

  @override
  String get delete => 'حذف';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'حذف هذا الإدخال؟';

  @override
  String get goal => 'الهدف اليومي (اتركه فارغًا لتعطيله)';

  @override
  String get soon => 'في المرحلة القادمة';

  @override
  String get system => 'النظام';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String ofGoal(int goal) {
    return 'من هدفك اليومي ($goal)';
  }
}
