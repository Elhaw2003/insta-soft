# Insta Soft — انستا سوفت

تطبيق موبايل لإدارة التقارير التجارية والمالية لمنشآت التجزئة والخدمات، مبني بـ **Flutter** ويدعم الواجهة بالكامل بالعربية (**RTL**).

يخدم نشاطات مثل المطاعم، الكافيهات، السوبر ماركت، الصيدليات، ومحلات التجزئة — مع متابعة المبيعات، المشتريات، المخازن، الحسابات، العملاء، الموردين، والأقساط.

---

## فكرة التطبيق

**Insta Soft** واجهة موبايل لعرض ومتابعة تقارير نظام Insta Soft Systems. بعد تسجيل الدخول، يختار المستخدم مجموعة تقارير (عملاء، موردين، مبيعات، …) ثم يفتح التقارير التفصيلية، مع إمكانية:

- البحث والفلترة حسب الفترة أو الاسم/الكود
- عرض الأرصدة والإحصائيات والملفات التفصيلية
- مشاركة التقارير عبر **واتساب** أو حفظها كـ **PDF**

<p align="center">
  <img src="docs/screenshots/03-login.png" width="220" alt="تسجيل الدخول" />
  <img src="docs/screenshots/06-home.png" width="220" alt="الشاشة الرئيسية" />
  <img src="docs/screenshots/05-public-services.png" width="220" alt="الخدمات العامة" />
</p>

---

## الوحدات الرئيسية (Features)

| الوحدة | الوظيفة |
|--------|---------|
| **Auth** | تسجيل الدخول، حفظ الجلسة بشكل آمن |
| **Home** | مجموعات التقارير والبحث بينها |
| **Customers** | أرصدة العملاء، ملف العميل، المشاركة |
| **Suppliers** | أرصدة الموردين |
| **Sales** | فواتير، صافي مبيعات، مرتجعات، حركة أصناف، جلسات |
| **Purchases** | تقارير المشتريات والمرتجعات |
| **Stores** | المخزون، الحركة، أرصدة المخازن، تقارير الأصناف |
| **Accounts** | ميزان المراجعة، القيود، الضرائب |
| **Installments** | العقود، المستحق/المتأخر، الأرباح، الضامنين |

<p align="center">
  <img src="docs/screenshots/01-customer-balances-share.png" width="220" alt="أرصدة العملاء ومشاركة التقرير" />
  <img src="docs/screenshots/02-customer-profile.png" width="220" alt="ملف العميل" />
  <img src="docs/screenshots/08-whatsapp-picker.png" width="220" alt="اختيار رقم واتساب" />
</p>

<p align="center">
  <img src="docs/screenshots/04-installment-profit.png" width="220" alt="تقرير الأرباح" />
  <img src="docs/screenshots/07-guarantor-details.png" width="220" alt="تفاصيل الضامن" />
</p>

---

## المعمارية (Architecture)

المشروع منظم **Feature-based** مع طبقات واضحة داخل كل ميزة:

```
lib/
├── main.dart / app.dart
├── core/                         # مشترك لكل التطبيق
│   ├── di.dart                   # GetIt (Dependency Injection)
│   ├── networking/               # Dio, ApiConsumer, Interceptor, EndPoints
│   ├── errors/                   # Exceptions, Failure, ErrorModel
│   ├── routing/                  # GoRouter
│   ├── theme/ / utilities/
│   ├── helper/                   # Secure storage, validation
│   └── shared_widgets/           # أزرار، حقول، شيت المشاركة، …
└── features/
    ├── auth/
    ├── home/
    ├── customers/
    ├── suppliers/
    ├── sales/
    ├── purchases/
    ├── stores/
    ├── accounts/
    └── installments/
         ├── data/
         │   ├── models/          # JSON models (+ generated .g.dart)
         │   └── repo/            # Interface + Implementation
         └── presentation/
             ├── cubit/           # State management (Bloc/Cubit)
             └── view/            # Screens + widgets
```

### تدفق البيانات

```text
UI (Screen / Widget)
        │
        ▼
   Cubit / State          ← flutter_bloc
        │
        ▼
   Repository             ← dartz (Either<Failure, T>)
        │
        ▼
   ApiConsumer (Dio)      ← Auth interceptor + network check
        │
        ▼
      Backend API
```

### مبادئ التصميم

1. **فصل الطبقات** — الـ UI لا ينادي الـ API مباشرة؛ يمر عبر Cubit → Repo.
2. **Dependency Injection** — التسجيل في `lib/core/di.dart` عبر `GetIt` (`sl`).
3. **أخطاء موحّدة** — تحويل استجابة Dio إلى `Failure` / رسائل من السيرفر كما هي.
4. **RTL افتراضي** — `Directionality` في `App` لكل الشاشات.
5. **مشاركة تقارير مشتركة** — `ReportShareBottomSheet` + helpers لكل موديول (واتساب / PDF).

---

## التقنيات المستخدمة

| التقنية | الاستخدام |
|---------|-----------|
| Flutter + Dart | الواجهة والمنطق |
| flutter_bloc | إدارة الحالة (Cubit) |
| get_it | حقن الاعتماديات |
| dio | الشبكة |
| go_router | التنقل |
| dartz | `Either` للنتائج/الأخطاء |
| flutter_secure_storage | توكن الجلسة |
| flutter_screenutil | تجاوب الشاشات |
| pdf + printing | تصدير التقارير PDF |
| url_launcher | فتح واتساب |
| json_serializable | نماذج الـ API |
| shimmer / fl_chart | تحميل وتصورات |

---

## التشغيل

### المتطلبات

- Flutter SDK (متوافق مع `sdk: ^3.12.1` في `pubspec.yaml`)
- اتصال بجهاز أو محاكي Android / iOS

### الأوامر

```bash
flutter pub get
flutter run
```

لتوليد ملفات الـ models بعد تعديل الـ JSON annotations:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## لقطات الشاشة

| الشاشة | الملف |
|--------|-------|
| تسجيل الدخول | [`docs/screenshots/03-login.png`](docs/screenshots/03-login.png) |
| الرئيسية | [`docs/screenshots/06-home.png`](docs/screenshots/06-home.png) |
| الخدمات العامة | [`docs/screenshots/05-public-services.png`](docs/screenshots/05-public-services.png) |
| أرصدة العملاء + مشاركة | [`docs/screenshots/01-customer-balances-share.png`](docs/screenshots/01-customer-balances-share.png) |
| اختيار رقم واتساب | [`docs/screenshots/08-whatsapp-picker.png`](docs/screenshots/08-whatsapp-picker.png) |
| ملف العميل | [`docs/screenshots/02-customer-profile.png`](docs/screenshots/02-customer-profile.png) |
| تقرير الأرباح | [`docs/screenshots/04-installment-profit.png`](docs/screenshots/04-installment-profit.png) |
| تفاصيل الضامن | [`docs/screenshots/07-guarantor-details.png`](docs/screenshots/07-guarantor-details.png) |

---

© Insta Soft Systems
