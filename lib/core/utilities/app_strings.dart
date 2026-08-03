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
  static const String invalidLoginResponse = 'استجابة تسجيل الدخول غير صحيحة';
  static const String incompleteLoginData = 'بيانات تسجيل الدخول غير مكتملة';
  static const String logout = 'تسجيل الخروج';
  static const String logoutSuccess = 'تم تسجيل الخروج بنجاح';
  static const String invalidLogoutResponse = 'استجابة تسجيل الخروج غير صحيحة';
  static const String logoutConfirmationTitle = 'تأكيد تسجيل الخروج';
  static const String logoutConfirmationMessage =
      'هل أنت متأكد من تسجيل الخروج؟';
  static const String cancel = 'إلغاء';
  static const String confirm = 'تأكيد';
  static const String unexpectedError = 'حدث خطأ غير متوقع';
  static const String invalidCredentials =
      'اسم المستخدم أو كلمة المرور غير صحيحة';
  static const String unauthorized = 'غير مصرح لك بالدخول';
  static const String services = 'الخدمات';
  static const String publicServicesTitle = 'الخدمات العامة';
  static const String contactSupport = 'كلم الدعم الفني';

  static const String shareReportTitle = 'مشاركة التقرير';
  static const String shareViaWhatsApp = 'واتساب';
  static const String shareViaWhatsAppSubtitle =
      'إرسال كشف حساب العميل عبر واتساب';
  static const String shareViaWhatsAppSupplierSubtitle =
      'إرسال كشف حساب المورد عبر واتساب';
  static const String shareViaWhatsAppSalesSubtitle =
      'إرسال تقرير المبيعات عبر واتساب';
  static const String shareViaWhatsAppPurchasesSubtitle =
      'إرسال تقرير المشتريات عبر واتساب';
  static const String shareViaWhatsAppAccountsSubtitle =
      'إرسال تقرير الحسابات عبر واتساب';
  static const String shareViaWhatsAppInstallmentsSubtitle =
      'إرسال تقرير التقسيط عبر واتساب';
  static const String shareViaWhatsAppStoresSubtitle =
      'إرسال تقرير المخازن عبر واتساب';
  static const String saveAsPdf = 'حفظ كـ PDF';
  static const String saveAsPdfSubtitle = 'حفظ التقرير كملف PDF';
  static const String noSupplierPhoneTitle = 'لا يوجد رقم هاتف';
  static const String noSupplierPhoneMessage =
      'لا يوجد رقم هاتف مسجل لهذا المورد.';
  static const String supplierLabel = 'المورد';
  static const String whatsAppSupplierIntro =
      'نرسل لكم كشف حسابكم الحالي.';
  static const String chooseWhatsAppNumber = 'اختر رقم واتساب';
  static const String fromSystemNumbers = 'من أرقام النظام';
  static const String orEnterAnotherNumber = 'أو أدخل رقمًا آخر';
  static const String sendViaWhatsApp = 'إرسال عبر واتساب';
  static const String sendToAnotherNumber = 'إرسال إلى رقم آخر';
  static const String noCustomerPhoneTitle = 'لا يوجد رقم هاتف';
  static const String noCustomerPhoneMessage =
      'لا يوجد رقم هاتف مسجل لهذا العميل.';
  static const String enterPhoneNumber = 'أدخل رقم الهاتف';
  static const String cannotOpenWhatsApp = 'تعذر فتح واتساب';
  static const String pdfExportFailed = 'تعذر إنشاء ملف PDF';
  static const String pdfExportSuccess = 'تم تجهيز ملف PDF';
  static const String phoneHintExample = '01xxxxxxxxx';
  static const String period = 'الفترة';
  static const String share = 'مشاركة';
  static const String reportDateLabel = 'تاريخ التقرير';
  static const String currencyEgp = 'جنيه';
  static const String whatsAppGreeting = 'السلام عليكم،';
  static const String whatsAppAccountIntro =
      'نرسل لكم كشف حسابكم الحالي.';
  static const String whatsAppThanks = 'شكراً لتعاملكم معنا.';
  static const String whatsAppFooterBrand = 'Insta Soft ERP';
  static const String customerLabel = 'العميل';

  static const String publicServicesBrand = 'Insta Soft Systems';
  static const String publicServicesWelcome =
      'مرحبًا بك في Insta Soft Systems';
  static const String publicServicesIntro =
      'نوفر حلولًا متكاملة تجمع بين البرمجيات والأجهزة لتلبية احتياجات مختلف الأنشطة التجارية، مع تقديم الدعم الفني والتحديثات المستمرة لضمان أفضل أداء.';
  static const String publicServicesSoftwareTitle = 'البرمجيات';
  static const String publicServicesHardwareTitle = 'الأجهزة';
  static const String publicServicesSupportTitle = 'خدماتنا';
  static const String publicServicesClosing =
      'نسعى إلى توفير حلول تقنية متكاملة تساعدك على إدارة أعمالك بكفاءة، مع توفير جميع الأجهزة والبرامج اللازمة لتشغيل نشاطك من مكان واحد.';

  static const List<String> publicServicesSoftwareItems = [
    'أنظمة نقاط البيع (POS)',
    'إدارة المبيعات والمشتريات',
    'إدارة المخازن والمخزون',
    'المحاسبة والتقارير المالية',
    'إدارة العملاء والموردين',
    'إدارة الموظفين والصلاحيات',
    'حلول للمطاعم، الكافيهات، السوبر ماركت، الصيدليات، ومحلات التجزئة',
  ];

  static const List<String> publicServicesHardwareItems = [
    'أجهزة نقاط البيع POS',
    'شاشات الكاشير وشاشات اللمس',
    'طابعات الفواتير الحرارية',
    'أجهزة قارئ الباركود (Barcode Scanner)',
    'أدراج النقود (Cash Drawer)',
    'موازين الباركود الإلكترونية',
    'أجهزة البصمة للحضور والانصراف',
    'أجهزة الدفع الإلكتروني المتوافقة مع الأنظمة',
  ];

  static const List<String> publicServicesSupportItems = [
    'تركيب وتشغيل الأنظمة',
    'التدريب على استخدام البرامج',
    'الدعم الفني والصيانة',
    'التحديثات الدورية',
    'النسخ الاحتياطي وحماية البيانات',
  ];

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
  static const String searchQueryTooLong = 'نص البحث يجب ألا يزيد عن 100 حرف';
  static const String retry = 'إعادة المحاولة';
  static const String invalidCatalogResponse = 'استجابة التقارير غير صحيحة';
  static const String incompleteCatalogData = 'بيانات التقارير غير مكتملة';

  // Sales
  static const String salesMenuTitle = 'المبيعات';
  static const String noSalesReportsYet = 'لا توجد تقارير مبيعات بعد';
  static const String salesInvoicesTitle = 'فواتير المبيعات';
  static const String salesSummaryTitle = 'ملخص المبيعات';
  static const String salesNetTitle = 'صافي المبيعات';
  static const String salesReturnsTitle = 'مرتجع المبيعات';
  static const String salesItemMovementTitle = 'حركة الأصناف';
  static const String salesShiftsTitle = 'الورديات';
  static const String salesDeletedItemsTitle = 'الأصناف المحذوفة';
  static const String beforeTotal = 'قبل الخصم';
  static const String discount = 'الخصم';
  static const String tax = 'الضريبة';
  static const String noSalesInvoices = 'لا توجد فواتير مبيعات';
  static const String invalidSalesInvoicesResponse =
      'استجابة فواتير المبيعات غير صحيحة';
  static const String includeReturns = 'تضمين المرتجعات';
  static const String invoicesCount = 'عدد الفواتير';
  static const String returnsTotal = 'إجمالي المرتجعات';
  static const String noSalesNet = 'لا توجد بيانات لصافي المبيعات';
  static const String invalidSalesNetResponse =
      'استجابة صافي المبيعات غير صحيحة';
  static const String noSalesReturns = 'لا توجد بيانات لمرتجع المبيعات';
  static const String invalidSalesReturnsResponse =
      'استجابة مرتجع المبيعات غير صحيحة';
  static const String qtySum = 'إجمالي الكمية';
  static const String totalSum = 'إجمالي المبلغ';
  static const String noSalesItemMovement = 'لا توجد حركة أصناف';
  static const String invalidSalesItemMovementResponse =
      'استجابة حركة الأصناف غير صحيحة';
  static const String sessionNumber = 'رقم الوردية';
  static const String sessionName = 'اسم الوردية';
  static const String timeIn = 'وقت الدخول';
  static const String timeOut = 'وقت الخروج';
  static const String sessionUser = 'المستخدم';
  static const String sessionPay = 'المدفوع';
  static const String treasuries = 'الخزائن';
  static const String treasuryIncome = 'الإيراد';
  static const String sessionInvoices = 'فواتير الوردية';
  static const String sessionItems = 'أصناف الوردية';
  static const String note = 'ملاحظة';
  static const String count = 'العدد';
  static const String sessionSales = 'المبيعات';
  static const String noSalesSessions = 'لا توجد ورديات';
  static const String invalidSalesSessionsResponse =
      'استجابة الورديات غير صحيحة';
  static const String invalidSalesSessionDetailResponse =
      'استجابة تفاصيل الوردية غير صحيحة';
  static const String salesSessionDetailTitle = 'تفاصيل الوردية';

  // Accounts
  static const String accountsMenuTitle = 'الحسابات';
  static const String noAccountReportsYet = 'لا توجد تقارير حسابات بعد';
  static const String accountTrialBalanceTitle = 'ميزان المراجعة';
  static const String noAccountTrialBalance = 'لا توجد بيانات لميزان المراجعة';
  static const String invalidAccountTrialBalanceResponse =
      'استجابة ميزان مراجعة الحسابات غير صحيحة';
  static const String accountCode = 'كود الحساب';
  static const String difference = 'الفرق';
  static const String accountJournalEntriesTitle = 'قيود اليومية';
  static const String noJournalEntries = 'لا توجد قيود يومية';
  static const String invalidJournalEntriesResponse =
      'استجابة قيود اليومية غير صحيحة';
  static const String journalEntryDetailsTitle = 'تفاصيل القيد';
  static const String dailyJournalTitle = 'القيد اليومي';
  static const String journalEntryNumber = 'رقم القيد';
  static const String journalEntryParties = 'أطراف القيد';
  static const String journalEntryBalanced = 'القيد متزن';
  static const String journalEntryUnbalanced = 'القيد غير متزن';
  static const String journalEntryLinesCount = 'عدد الأطراف';
  static const String fromAccountPrefix = 'من حـ/';
  static const String toAccountPrefix = 'إلى حـ/';
  static const String emptyAmountPlaceholder = '-';
  static const String taxReportTitle = 'تقرير الضريبة';
  static const String invalidTaxReportResponse =
      'استجابة تقرير الضريبة غير صحيحة';
  static const String salesTaxSectionTitle = 'ضريبة المبيعات';
  static const String purchasesTaxSectionTitle = 'ضريبة المشتريات';
  static const String taxSummarySectionTitle = 'ملخص الضريبة';
  static const String taxableBase = 'الخاضع للضريبة';
  static const String nonTaxableBase = 'غير الخاضع للضريبة';
  static const String salesTaxAmount = 'ضريبة المبيعات';
  static const String purchasesTaxAmount = 'ضريبة المشتريات';
  static const String taxableReturns = 'المرتجعات الخاضعة';
  static const String returnsTax = 'ضريبة المرتجعات';
  static const String taxPayable = 'الضريبة المستحقة';

  // Stores
  static const String storesMenuTitle = 'تقارير المخازن';
  static const String storesWarehousesCategoryTitle = 'المخازن';
  static const String storesWarehousesCategorySubtitle =
      'تقارير الجرد وحركة المخازن';
  static const String storesWarehousesMenuTitle = 'تقارير المخازن';
  static const String noStoresWarehousesReportsYet =
      'لا توجد تقارير مخازن بعد';
  static const String storesItemsCategoryTitle = 'الأصناف';
  static const String storesItemsCategorySubtitle =
      'تقارير الأرصدة والمبيعات';
  static const String storesItemsMenuTitle = 'تقارير الأصناف';
  static const String noStoresItemsReportsYet = 'لا توجد تقارير أصناف بعد';
  static const String itemSalesTotalsTitle = 'إجمالي مبيعات الأصناف';
  static const String itemSalesTotalsSubtitle =
      'عرض كميات ومبالغ مبيعات الأصناف';
  static const String itemSalesTotalsByUnitTitle =
      'إجمالي مبيعات الأصناف بالوحدة';
  static const String itemSalesTotalsByUnitSubtitle =
      'عرض مبيعات الأصناف حسب الوحدة';
  static const String invalidItemSalesTotalsResponse =
      'استجابة إجمالي مبيعات الأصناف غير صحيحة';
  static const String invalidItemSalesTotalsByUnitResponse =
      'استجابة إجمالي مبيعات الأصناف بالوحدة غير صحيحة';
  static const String noItemSalesTotals = 'لا توجد بيانات مبيعات أصناف';
  static const String noItemSalesTotalsByUnit =
      'لا توجد بيانات مبيعات أصناف بالوحدة';
  static const String itemPurchaseTotalsTitle = 'إجمالي مشتريات الأصناف';
  static const String itemPurchaseTotalsSubtitle =
      'عرض كميات ومبالغ مشتريات الأصناف';
  static const String invalidItemPurchaseTotalsResponse =
      'استجابة إجمالي مشتريات الأصناف غير صحيحة';
  static const String noItemPurchaseTotals = 'لا توجد بيانات مشتريات أصناف';
  static const String quantitiesSectionTitle = 'الكميات';
  static const String salesAmountsSectionTitle = 'مبالغ المبيعات';
  static const String purchaseAmountsSectionTitle = 'مبالغ المشتريات';
  static const String soldQuantityLabel = 'الكمية المباعة';
  static const String purchasedQuantityLabel = 'الكمية المشتراة';
  static const String returnedQuantityLabel = 'الكمية المرتجعة';
  static const String netQuantityLabel = 'صافي الكمية';
  static const String totalSalesLabel = 'إجمالي المبيعات';
  static const String returnedSalesLabel = 'مبيعات المرتجع';
  static const String netSalesLabel = 'صافي المبيعات';
  static const String totalPurchasesLabel = 'إجمالي المشتريات';
  static const String returnedPurchasesLabel = 'مشتريات المرتجع';
  static const String netPurchasesLabel = 'صافي المشتريات';
  static const String storesAlertsCategoryTitle = 'التنبيهات';
  static const String storesAlertsCategorySubtitle =
      'تقارير التنبيهات والأرصدة';
  static const String storesAlertsMenuTitle = 'تقارير التنبيهات';
  static const String noStoresAlertsReportsYet =
      'لا توجد تقارير تنبيهات بعد';
  static const String storesInventorySection = 'الجرد';
  static const String storesMovementSection = 'الحركة';
  static const String storesBalancesSection = 'الأرصدة';
  static const String storeInventoryTitle = 'جرد المخزن';
  static const String storeInventorySubtitle = 'عرض كميات الأصناف في المخزن';
  static const String storeInventoryCostTitle = 'جرد المخزن بالتكلفة';
  static const String storeInventoryCostSubtitle =
      'عرض الجرد مع قيم التكلفة';
  static const String storeInventoryPeriodTitle = 'جرد المخزن خلال فترة';
  static const String storeInventoryPeriodSubtitle =
      'جرد المخزن خلال فترة محددة';
  static const String storeInventoryCostPeriodTitle =
      'جرد المخزن بالتكلفة خلال فترة';
  static const String storeInventoryCostPeriodSubtitle =
      'جرد بالتكلفة خلال فترة محددة';
  static const String storeMovementTitle = 'حركة المخزن';
  static const String storeMovementSubtitle = 'متابعة حركة الأصناف';
  static const String storeMovementCostTitle = 'حركة المخزن بالتكلفة';
  static const String storeMovementCostSubtitle =
      'حركة المخزن مع قيم التكلفة';
  static const String storeBalancesByStoreTitle = 'أرصدة حسب المخزن';
  static const String storeBalancesByStoreSubtitle =
      'عرض الأرصدة لكل مخزن';
  static const String storeReportComingSoon = 'التقرير قيد التجهيز';
  static const String invalidStockStoresResponse =
      'استجابة قائمة المخازن غير صحيحة';
  static const String invalidInventoryCountResponse =
      'استجابة جرد المخزن غير صحيحة';
  static const String storeLabel = 'المخزن';
  static const String selectStoreHint = 'اختر المخزن';
  static const String storeRequiredError = 'يرجى اختيار المخزن';
  static const String reportTypeLabel = 'نوع التقرير';
  static const String reportTypeDetailed = 'مفصل';
  static const String reportTypeSummary = 'مجمل';
  static const String displayUnitLabel = 'وحدة العرض';
  static const String unitLarge = 'الوحدة الكبرى';
  static const String unitSmall = 'الوحدة الصغرى';
  static const String includeZeroBalance =
      'إظهار الأصناف ذات الرصيد صفر';
  static const String reportFilters = 'فلاتر التقرير';
  static const String showReport = 'عرض التقرير';
  static const String selectFiltersThenShowReport =
      'اختر الفلاتر ثم اضغط عرض التقرير';
  static const String noInventoryDataTitle = 'لا توجد بيانات';
  static const String noInventoryDataSubtitle =
      'لا توجد أصناف مطابقة للفلاتر المحددة.';
  static const String itemCodeLabel = 'الكود';
  static const String unitLabel = 'الوحدة';
  static const String rowNumberHeader = '#';
  static const String quantityLabel = 'الكمية';
  static const String unitCostLabel = 'سعر الوحدة';
  static const String totalCostLabel = 'إجمالي التكلفة';
  static const String inventoryCostTotalLabel = 'إجمالي تكلفة المخزون';
  static const String inventoryDatedCostTotalLabel =
      'إجمالي تكلفة المخزون خلال الفترة';
  static const String invalidInventoryCostResponse =
      'استجابة جرد التكلفة غير صحيحة';
  static const String invalidStoreMovementResponse =
      'استجابة حركة المخزن غير صحيحة';
  static const String invalidStoreMovementCostResponse =
      'استجابة حركة المخزن بالتكلفة غير صحيحة';
  static const String openingBalanceLabel = 'الرصيد الافتتاحي';
  static const String incomingQuantityLabel = 'الوارد';
  static const String outgoingQuantityLabel = 'المنصرف';
  static const String currentBalanceLabel = 'الرصيد الحالي';
  static const String openingCostLabel = 'التكلفة الافتتاحية';
  static const String incomingCostLabel = 'تكلفة الوارد';
  static const String outgoingCostLabel = 'تكلفة المنصرف';
  static const String currentCostLabel = 'التكلفة الحالية';
  static const String invalidStoreBalancesResponse =
      'استجابة أرصدة المخزن غير صحيحة';
  static const String buyPriceLabel = 'سعر الشراء';
  static const String balanceLabel = 'الرصيد';
  static const String balanceCostLabel = 'تكلفة الرصيد';

  // Installments
  static const String installmentsMenuTitle = 'التقسيط';
  static const String noInstallmentReportsYet = 'لا توجد تقارير تقسيط بعد';
  static const String dueInstallmentsTitle = 'الأقساط المستحقة';
  static const String noDueInstallments = 'لا توجد أقساط مستحقة حالياً';
  static const String invalidDueInstallmentsResponse =
      'استجابة الأقساط المستحقة غير صحيحة';
  static const String amountToCollect = 'المطلوب تحصيله';
  static const String installmentsCount = 'عدد الأقساط';
  static const String installmentsAmountSum = 'إجمالي قيمة الأقساط';
  static const String installmentsUnit = 'أقساط';
  static const String contractNumberPrefix = 'عقد #';
  static const String installmentNumberPrefix = 'القسط رقم ';
  static const String dueDateLabel = 'تاريخ الاستحقاق';
  static const String installmentAmount = 'قيمة القسط';
  static const String remainingAmount = 'المتبقي';
  static const String paidProgressPrefix = 'تم سداد';
  static const String notPaidYet = 'لم يتم السداد';
  static const String installmentStatementsTitle = 'كشف حساب التقسيط';
  static const String noInstallmentStatements = 'لا توجد كشوف حساب تقسيط';
  static const String invalidInstallmentStatementsResponse =
      'استجابة كشف حساب التقسيط غير صحيحة';
  static const String contractsCount = 'عدد العقود';
  static const String totalPaid = 'إجمالي المدفوع';
  static const String totalBalanceDue = 'إجمالي المتبقي';
  static const String finalAmount = 'القيمة النهائية';
  static const String downPayment = 'المقدم';
  static const String paidTotal = 'إجمالي المدفوع';
  static const String balanceDue = 'المتبقي المستحق';
  static const String statementStatusNew = 'جديد';
  static const String statementStatusInProgress = 'جارٍ';
  static const String statementStatusCompleted = 'مكتمل';
  static const String statementStatusUnknown = 'غير محدد';
  static const String overdueInstallmentsTitle = 'الأقساط المتأخرة';
  static const String noOverdueInstallments =
      'لا توجد أقساط متأخرة';
  static const String invalidOverdueInstallmentsResponse =
      'استجابة الأقساط المتأخرة غير صحيحة';
  static const String overdueInstallmentsCount = 'الأقساط المتأخرة';
  static const String overdueTotalAmount = 'إجمالي المبلغ';
  static const String overdueTotalRemaining = 'إجمالي المتبقي';
  static const String installmentNumberLabel = 'رقم القسط';
  static const String daysOverdueUnit = 'يوم تأخير';
  static const String expectedRevenueTitle = 'الإيراد المتوقع';
  static const String noExpectedRevenue = 'لا يوجد إيراد متوقع';
  static const String invalidExpectedRevenueResponse =
      'استجابة الإيراد المتوقع غير صحيحة';
  static const String expectedRevenueAmount = 'الإيراد المتوقع';
  static const String activeContractsTitle = 'العقود النشطة';
  static const String noActiveContracts = 'لا توجد عقود نشطة';
  static const String invalidActiveContractsResponse =
      'استجابة العقود النشطة غير صحيحة';
  static const String invoiceNumberPrefix = 'فاتورة #';
  static const String guarantorName = 'الضامن';
  static const String financialInfo = 'البيانات المالية';
  static const String interestInfo = 'الفائدة';
  static const String contractDuration = 'مدة العقد';
  static const String monthlyAmount = 'القسط الشهري';
  static const String monthsUnit = 'شهر';
  static const String startDate = 'تاريخ البداية';
  static const String endDate = 'تاريخ النهاية';
  static const String installmentProfitTitle = 'تقرير الأرباح';
  static const String noInstallmentProfit = 'لا توجد سجلات أرباح';
  static const String invalidInstallmentProfitResponse =
      'استجابة تقرير الأرباح غير صحيحة';
  static const String totalProfit = 'إجمالي الأرباح';
  static const String totalAmount = 'إجمالي المبلغ';
  static const String guarantorsReportTitle = 'تقرير الضامنين';
  static const String noGuarantors = 'لا يوجد ضامنون';
  static const String invalidGuarantorsResponse =
      'استجابة تقرير الضامنين غير صحيحة';
  static const String guarantorDetailsTitle = 'تفاصيل الضامن';
  static const String noGuarantorContracts = 'لا توجد عقود';
  static const String invalidGuarantorDetailResponse =
      'استجابة تفاصيل الضامن غير صحيحة';
  static const String guarantorCodeLabel = 'كود الضامن';
  static const String contractsUnit = 'عقود';
  static const String guaranteedContracts = 'العقود المضمونة';

  // Purchases
  static const String purchasesMenuTitle = 'المشتريات';
  static const String purchaseInvoicesTitle = 'إجمالي المشتريات';
  static const String noPurchaseInvoices = 'لا توجد فواتير مشتريات';
  static const String invalidPurchaseInvoicesResponse =
      'استجابة إجمالي المشتريات غير صحيحة';
  static const String showInvoiceItems = 'عرض الأصناف';
  static const String noInvoiceItems = 'لا توجد أصناف في هذه الفاتورة';
  static const String purchaseNetTitle = 'صافي المشتريات';
  static const String noPurchaseNet = 'لا توجد بيانات لصافي المشتريات';
  static const String invalidPurchaseNetResponse =
      'استجابة صافي المشتريات غير صحيحة';
  static const String purchaseReturnInvoicesTitle = 'إجمالي مرتجع المشتريات';
  static const String noPurchaseReturnInvoices = 'لا توجد فواتير مرتجع مشتريات';
  static const String invalidPurchaseReturnInvoicesResponse =
      'استجابة إجمالي مرتجع المشتريات غير صحيحة';
  static const String purchaseReturnsNetTitle = 'صافي مرتجع المشتريات';
  static const String noPurchaseReturnsNet =
      'لا توجد بيانات لصافي مرتجع المشتريات';
  static const String invalidPurchaseReturnsNetResponse =
      'استجابة صافي مرتجع المشتريات غير صحيحة';
  static const String purchaseItemMovementTitle = 'حركة مشتريات الأصناف';
  static const String noPurchaseItemMovement = 'لا توجد حركة مشتريات أصناف';
  static const String invalidPurchaseItemMovementResponse =
      'استجابة حركة مشتريات الأصناف غير صحيحة';
  static const String purchaseReturnItemMovementTitle = 'حركة مرتجع المشتريات';
  static const String noPurchaseReturnItemMovement =
      'لا توجد حركة مرتجع مشتريات أصناف';
  static const String invalidPurchaseReturnItemMovementResponse =
      'استجابة حركة مرتجع المشتريات غير صحيحة';
  static const String purchaseItemTotalsTitle = 'إجمالي مشتريات الأصناف';
  static const String noPurchaseItemTotals = 'لا توجد بيانات لمشتريات الأصناف';
  static const String invalidPurchaseItemTotalsResponse =
      'استجابة إجمالي مشتريات الأصناف غير صحيحة';
  static const String groupByLabel = 'تجميع بواسطة';
  static const String groupByDay = 'يوم';
  static const String groupByWeek = 'أسبوع';
  static const String groupByMonth = 'شهر';
  static const String groupByYear = 'سنة';

  // Suppliers
  static const String suppliersMenuTitle = 'الموردين';
  static const String noSupplierReportsYet = 'لا توجد تقارير موردين بعد';
  static const String supplierBalancesTitle = 'أرصدة الموردين';
  static const String supplierDebtorsTitle = 'المدينون';
  static const String supplierCreditorsTitle = 'الدائنين';
  static const String supplierOverCreditTitle = 'تعدت الحد الائتماني';
  static const String supplierTrialBalanceTitle = 'ميزان المراجعة';
  static const String supplierAccountMovementTitle = 'حركة مورد';
  static const String supplierItemMovementTitle = 'حركة الأصناف';
  static const String supplierSingleItemMovementTitle = 'حركة حساب مع صنف';
  static const String supplierLifecycleTitle = 'دورة حياة الصنف';
  static const String purchaseQty = 'كمية المشتريات';
  static const String purchaseReturnQty = 'كمية مرتجع المشتريات';
  static const String netPurchases = 'صافي المشتريات';
  static const String saleQty = 'كمية المبيعات';
  static const String saleReturnQty = 'كمية مرتجع المبيعات';
  static const String netSales = 'صافي المبيعات';
  static const String remainingQty = 'المتبقي';
  static const String purchaseTotal = 'إجمالي المشتريات';
  static const String saleTotal = 'إجمالي المبيعات';
  static const String accountName = 'الحساب';
  static const String searchSuppliersHint = 'ابحث باسم أو كود المورد...';
  static const String noSuppliersFound = 'لا توجد موردين';
  static const String noSupplierItemMovement = 'لا توجد حركة أصناف لهذا المورد';
  static const String noSupplierAccountMovement = 'لا توجد حركة لهذا المورد';
  static const String noSupplierLifecycle = 'لا توجد بيانات لدورة حياة الصنف';
  static const String invalidSupplierBalancesResponse =
      'استجابة أرصدة الموردين غير صحيحة';
  static const String invalidSupplierTrialBalanceResponse =
      'استجابة ميزان مراجعة الموردين غير صحيحة';
  static const String invalidSupplierAccountMovementResponse =
      'استجابة حركة المورد غير صحيحة';
  static const String invalidSupplierItemMovementResponse =
      'استجابة حركة أصناف المورد غير صحيحة';
  static const String invalidSupplierLifecycleResponse =
      'استجابة دورة حياة الصنف غير صحيحة';
  static const String suppliersCount = 'عدد الموردين';
  static const String supplierCodeHint = 'كود المورد';
  static const String supplierName = 'اسم المورد';

  // Customer Balances
  static const String customersMenuTitle = 'العملاء';
  static const String customerBalancesTitle = 'أرصدة العملاء';
  static const String customerDebtorsTitle = 'المدينون';
  static const String customerCreditorsTitle = 'الدائنين';
  static const String customerOverCreditTitle = 'تعدت الحد الائتماني';
  static const String customerEarningsTitle = 'أرباح العملاء';
  static const String customerStagnantTitle = 'العملاء الراكدون';
  static const String customerTrialBalanceTitle = 'ميزان المراجعة';
  static const String customerAccountMovementTitle = 'حركة العميل';
  static const String customerItemMovementTitle = 'حركة الأصناف';
  static const String customerSingleItemMovementTitle = 'حركة حساب مع صنف';
  static const String customerLifecycleTitle = 'دورة حياة العميل والصنف';
  static const String lifecycleSummary = 'ملخص';
  static const String lifecycleDetailed = 'تفصيلي';
  static const String debit = 'مدين';
  static const String credit = 'دائن';
  static const String statement = 'البيان';
  static const String date = 'التاريخ';
  static const String runningBalance = 'الرصيد الجاري';
  static const String openingBalance = 'افتتاحي';
  static const String openingBalanceAmount = 'الرصيد الافتتاحي';
  static const String periodMovement = 'حركة الفترة';
  static const String closingTotal = 'الإجمالي';
  static const String docNumber = 'رقم المستند';
  static const String itemCode = 'كود الصنف';
  static const String itemName = 'اسم الصنف';
  static const String inQty = 'كمية وارد';
  static const String outQty = 'كمية صادر';
  static const String returnedQty = 'الكمية المرتجعة';
  static const String netQty = 'صافي الكمية';
  static const String soldTotal = 'إجمالي المبيعات';
  static const String invoiceNumber = 'رقم الفاتورة';
  static const String unit = 'الوحدة';
  static const String qty = 'الكمية';
  static const String invoiceTotal = 'إجمالي الفاتورة';
  static const String invoicePaid = 'المدفوع';
  static const String invoiceResidual = 'المتبقي';
  static const String paymentType = 'نوع الدفع';
  static const String stockBalanceAfter = 'رصيد المخزون بعد الحركة';
  static const String price = 'السعر';
  static const String total = 'الإجمالي';
  static const String sortProfitDesc = 'الأعلى ربحًا أولًا';
  static const String sortProfitAsc = 'الأقل ربحًا أولًا';
  static const String invalidCustomerEarningsResponse =
      'استجابة أرباح العملاء غير صحيحة';
  static const String invalidCustomerStagnantResponse =
      'استجابة العملاء الراكدين غير صحيحة';
  static const String invalidCustomerTrialBalanceResponse =
      'استجابة ميزان المراجعة غير صحيحة';
  static const String invalidCustomerAccountMovementResponse =
      'استجابة حركة العميل غير صحيحة';
  static const String invalidCustomerItemMovementResponse =
      'استجابة حركة الأصناف غير صحيحة';
  static const String invalidCustomerLifecycleResponse =
      'استجابة دورة حياة العميل والصنف غير صحيحة';
  static const String customerDetailsTitle = 'تفاصيل العميل';
  static const String searchCustomersHint = 'ابحث باسم أو كود العميل...';
  static const String noCustomersFound = 'لا توجد عملاء';
  static const String invalidCustomerBalancesResponse =
      'استجابة أرصدة العملاء غير صحيحة';
  static const String balance = 'الرصيد';
  static const String creditLimit = 'حد الائتمان';
  static const String phone = 'الهاتف';
  static const String address = 'العنوان';
  static const String customersCount = 'عدد العملاء';
  static const String balanceSum = 'إجمالي الأرصدة';
  static const String customerCodeHint = 'كود العميل';
  static const String customerNotFound = 'العميل غير موجود';
  static const String customerProfile = 'ملف العميل';
  static const String customerName = 'اسم العميل';
  static const String customerInfo = 'بيانات العميل';
  static const String currentPeriod = 'الفترة الحالية';
  static const String previousPeriod = 'الفترة السابقة';
  static const String sales = 'المبيعات';
  static const String profit = 'الأرباح';
  static const String returns = 'المرتجعات';
  static const String qtySold = 'الكمية المباعة';
  static const String purchases = 'المشتريات';
  static const String purchaseReturns = 'مرتجع المشتريات';
  static const String trends = 'الاتجاهات';
  static const String monthlyChart = 'الأداء الشهري';
  static const String customDateRange = 'فترة مخصصة';
  static const String selectPeriod = 'اختر الفترة';
  static const String noCustomerStatistics = 'لا توجد إحصائيات لهذا العميل';
  static const String noCustomerAccountMovement = 'لا توجد حركة لهذا العميل';
  static const String noCustomerItemMovement = 'لا توجد حركة أصناف لهذا العميل';
  static const String noCustomerLifecycle = 'لا توجد بيانات لدورة الحياة';
  static const String loadMore = 'تحميل المزيد';
  static const String loadingMore = 'جاري التحميل...';
  static const String invalidCustomerStatisticsResponse =
      'استجابة إحصائيات العميل غير صحيحة';
}
