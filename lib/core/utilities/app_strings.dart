class AppStrings {
  AppStrings._();

  static const String appName = 'انستا سوفت';

  // Login
  static const String loginWelcome = 'مرحباً بك';
  static const String loginSubtitle = 'سجّل دخولك لإدارة المبيعات والكاشير';
  static const String userName = 'اسم المستخدم';
  static const String password = 'كلمة المرور';
  static const String forgotPassword = 'نسيت كلمة المرور؟';
  static const String login = 'تسجيل الدخول';
  static const String loginSuccess = 'تم تسجيل الدخول بنجاح';
  static const String unexpectedError = 'حدث خطأ غير متوقع';
  static const String invalidCredentials =
      'اسم المستخدم أو كلمة المرور غير صحيحة';
  static const String unauthorized = 'غير مصرح لك بالدخول';
  static const String services = 'الخدمات';
  static const String contactSupport = 'كلم الدعم الفني';

  /// رقم الدعم الفني (عدلّه حسب الرقم الفعلي)
  static const String supportPhone = '01147157504';

  static const String cannotOpenDialer = 'تعذر فتح تطبيق الاتصال';

  // Validation - Name
  static const String nameRequired = 'من فضلك أدخل الاسم';
  static const String nameTooShort = 'الاسم يجب ألا يقل عن 3 أحرف';

  // Validation - Email
  static const String emailRequired = 'من فضلك أدخل البريد الإلكتروني';
  static const String emailInvalid = 'البريد الإلكتروني غير صحيح';

  // Validation - Password
  static const String passwordRequired = 'من فضلك أدخل كلمة المرور';
  static const String passwordShort = 'كلمة المرور يجب ألا تقل عن 8 أحرف';
  static const String passwordNoUppercase =
      'كلمة المرور يجب أن تحتوي على حرف كبير واحد على الأقل';
  static const String passwordNoLowercase =
      'كلمة المرور يجب أن تحتوي على حرف صغير واحد على الأقل';
  static const String passwordNoNumber =
      'كلمة المرور يجب أن تحتوي على رقم واحد على الأقل';
  static const String passwordNoSpecialCharacter =
      'كلمة المرور يجب أن تحتوي على رمز خاص واحد على الأقل';

  // Validation - Phone
  static const String phoneRequired = 'من فضلك أدخل رقم الهاتف';
  static const String phoneInvalid = 'رقم الهاتف غير صحيح';

  // Validation - Confirm Password
  static const String confirmPasswordRequired = 'من فضلك أكد كلمة المرور';
  static const String confirmPasswordNotMatch = 'كلمتا المرور غير متطابقتين';

  // Home
  static const String reportsTitle = 'التقارير';
  static const String reportsSubtitle = 'اختر مجموعة التقارير للمتابعة';
  static const String searchReportsHint = 'ابحث في مجموعات التقارير...';
  static const String noSearchResults = 'لا توجد نتائج مطابقة للبحث';
  static const String searchQueryTooLong =
      'نص البحث يجب ألا يزيد عن 100 حرف';
  static const String retry = 'إعادة المحاولة';
  static const String invalidCatalogResponse = 'استجابة التقارير غير صحيحة';
  static const String incompleteCatalogData = 'بيانات التقارير غير مكتملة';
}
