// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'دورك';

  @override
  String get tagline => 'احجز موعدك في العيادة بسهولة';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get signInSubtitle => 'سجّل الدخول لإدارة مواعيدك';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get noAccount => 'جديد في دورك؟';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get signUpTitle => 'أنشئ حسابك';

  @override
  String get signUpSubtitle => 'احجز مواعيدك وتابعها في مكان واحد';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get fullNameHint => 'أدخل اسمك الكامل';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get alreadyAccount => 'لديك حساب بالفعل؟';

  @override
  String get verifyTitle => 'تأكيد البريد الإلكتروني';

  @override
  String verifySubtitle(String email) {
    return 'أرسلنا رمزاً من 6 أرقام إلى $email';
  }

  @override
  String get verificationCode => 'رمز التحقق';

  @override
  String get verify => 'تأكيد';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String resendIn(int seconds) {
    return 'إعادة الإرسال بعد $seconds ثانية';
  }

  @override
  String get codeSent => 'أُرسل رمز جديد إلى بريدك الإلكتروني';

  @override
  String get forgotTitle => 'استعادة كلمة المرور';

  @override
  String get forgotSubtitle =>
      'أدخل بريدك الإلكتروني وسنرسل إليك رمزاً من 6 أرقام';

  @override
  String get sendCode => 'إرسال الرمز';

  @override
  String get resetTitle => 'تعيين كلمة مرور جديدة';

  @override
  String resetSubtitle(String email) {
    return 'أدخل الرمز المُرسل إلى $email واختر كلمة مرور جديدة';
  }

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get resetPassword => 'حفظ كلمة المرور الجديدة';

  @override
  String get passwordUpdated => 'تم تحديث كلمة المرور. سجّل الدخول بها الآن.';

  @override
  String get backToSignIn => 'العودة إلى تسجيل الدخول';

  @override
  String get continueAsGuest => 'التصفح كزائر';

  @override
  String get guestBanner => 'أنت تتصفح كزائر. سجّل الدخول لحجز موعد.';

  @override
  String get serviceNotConfigured =>
      'الخدمة غير مهيأة بعد. يمكنك تصفح التطبيق كزائر في الوقت الحالي.';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get exitGuest => 'الخروج من وضع الزائر';

  @override
  String get home => 'الرئيسية';

  @override
  String get myBookings => 'حجوزاتي';

  @override
  String get account => 'حسابي';

  @override
  String greeting(String name) {
    return 'مرحباً، $name';
  }

  @override
  String get guestName => 'زائر';

  @override
  String get homePlaceholderTitle => 'الأطباء والتخصصات في الخطوة التالية';

  @override
  String get homePlaceholderBody =>
      'هذه هي الواجهة الرئيسية لدورك. تصفح التخصصات والأطباء يأتي في الجلسة التالية.';

  @override
  String get bookingsPlaceholderTitle => 'لا توجد حجوزات بعد';

  @override
  String get bookingsPlaceholderBody => 'ستظهر مواعيدك القادمة والسابقة هنا.';

  @override
  String get language => 'اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'English';

  @override
  String get theme => 'المظهر';

  @override
  String get lightTheme => 'فاتح';

  @override
  String get darkTheme => 'داكن';

  @override
  String signedInAs(String email) {
    return 'مسجّل الدخول بـ $email';
  }

  @override
  String get guestMode => 'وضع الزائر';

  @override
  String get nameRequired => 'يرجى إدخال الاسم';

  @override
  String get emailRequired => 'يرجى إدخال البريد الإلكتروني';

  @override
  String get emailInvalid => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get passwordRequired => 'يرجى إدخال كلمة المرور';

  @override
  String get passwordTooShort => 'يجب ألا تقل كلمة المرور عن 6 أحرف';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get codeRequired => 'يرجى إدخال رمز التحقق';

  @override
  String get codeInvalid => 'يجب أن يتكون الرمز من 6 أرقام';

  @override
  String get errorInvalidCredentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get errorEmailNotConfirmed =>
      'لم يتم تأكيد بريدك الإلكتروني بعد. أدخل الرمز الذي أرسلناه إليك.';

  @override
  String get errorUserExists => 'يوجد حساب بهذا البريد الإلكتروني بالفعل';

  @override
  String get errorWeakPassword => 'كلمة المرور ضعيفة. اختر كلمة مرور أقوى.';

  @override
  String get errorInvalidCode => 'الرمز غير صحيح. تحقق منه وحاول مرة أخرى.';

  @override
  String get errorExpiredCode => 'انتهت صلاحية الرمز. اطلب رمزاً جديداً.';

  @override
  String get errorRateLimit => 'محاولات كثيرة. انتظر قليلاً ثم حاول مرة أخرى.';

  @override
  String get errorNetwork =>
      'مشكلة في الاتصال. تحقق من الإنترنت وحاول مرة أخرى.';

  @override
  String get errorNotConfigured => 'الخدمة غير مهيأة بعد';

  @override
  String get errorUnknown => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get total => 'الإجمالي';

  @override
  String get confirmBooking => 'تأكيد الحجز';

  @override
  String get currencyEgp => 'جنيه';
}
