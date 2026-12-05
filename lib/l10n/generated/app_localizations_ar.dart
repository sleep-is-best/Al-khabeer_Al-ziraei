// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'الخبير الزراعي';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navDiagnose => 'تشخيص';

  @override
  String get navLibrary => 'مكتبة النباتات';

  @override
  String get navHistory => 'السجل';

  @override
  String get navAssistant => 'المساعد';

  @override
  String get diagnoseAnalyzingTitle => 'جاري تحليل ورقة النبات...';

  @override
  String get diagnoseCaptureTitle => 'التقط صورة للتشخيص';

  @override
  String get diagnoseAnalyzingBody =>
      'نحن نستخدم الذكاء الاصطناعي لتحديد المرض بدقة عالية.';

  @override
  String get diagnoseCaptureBody =>
      'ضع ورقة النبات في منتصف الإطار للحصول على أدق النتائج.';

  @override
  String get diagnoseActionCapture => 'التقط صورة الآن';

  @override
  String get diagnoseActionGallery => 'اختر من المعرض';

  @override
  String get resultsTitle => 'تفاصيل التشخيص الذكي';

  @override
  String resultsConfidence(Object percentage) {
    return '$percentage% دقة';
  }

  @override
  String resultsAnalysis(Object disease) {
    return 'يشير تحليلنا للذكاء الاصطناعي إلى أن هذا النبات قد يكون مصاباً بـ $disease. يرجى مراجعة خبير زراعي محلي للتأكد من العلاج المناسب.';
  }

  @override
  String get resultsActionsTitle => 'الإجراءات الموصى بها';

  @override
  String get resultsActionWaterTitle => 'تنظيم الري';

  @override
  String get resultsActionWaterBody =>
      'تأكد من أن التربة رطبة ولكن ليست مشبعة بالمياه الزائدة.';

  @override
  String get resultsActionSunTitle => 'مراقبة ضوء الشمس';

  @override
  String get resultsActionSunBody =>
      'تجنب أشعة الشمس المباشرة في وقت الظهيرة إذا كانت الأوراق محترقة.';

  @override
  String get resultsActionSafetyTitle => 'الوقاية العامة';

  @override
  String get resultsActionSafetyBody =>
      'قم بعزل النباتات المصابة لمنع انتقال العدوى للباقي.';

  @override
  String get resultsBack => 'العودة للماسح الضوئي';

  @override
  String get homeServicesTitle => 'الخدمات الزراعية';

  @override
  String get homeLibraryTitle => 'المكتبة الشاملة';

  @override
  String get homeLibraryBody => 'تصفح النباتات والأمراض';

  @override
  String get homeAssistantTitle => 'خبيرك الذكي';

  @override
  String get homeAssistantBody => 'محادثة فورية مباشرة';

  @override
  String get homeHistoryTitle => 'سجل التشخيص';

  @override
  String get homeHistoryBody => 'نتائجك السابقة';

  @override
  String get homeAnalyticsTitle => 'الإحصائيات';

  @override
  String get homeAnalyticsBody => 'تحليل البيانات';

  @override
  String get homeStartDiagnoseTitle => 'ابدأ التشخيص الفوري';

  @override
  String get homeStartDiagnoseBody =>
      'استخدم الذكاء الاصطناعي لاكتشاف الأمراض وعلاجها بضغطة واحدة.';

  @override
  String get homeStartDiagnoseAction => 'فتح الكاميرا';

  @override
  String get assistantHint => 'اسأل عن أمراض النباتات...';

  @override
  String assistantBotGreeting(Object text) {
    return 'أنا خبيرك الزراعي. لقد استلمت سؤالك حول \"$text\". سأقوم بمراجعة قاعدة البيانات الزراعية الخاصة بي وتقديم أفضل النصائح لك.';
  }

  @override
  String get assistantSuggestion1 => 'كيف أعالج صدأ القمح؟';

  @override
  String get assistantSuggestion2 => 'نصائح لري الطماطم';

  @override
  String get assistantSuggestion3 => 'مكافحة حشرات الأشجار';

  @override
  String get settingsTooltip => 'الإعدادات';

  @override
  String get homeWelcomeTitle => 'أهلاً بك في الخبير الزراعي';

  @override
  String get homeWelcomeBody => 'افحص نباتاتك وتابع صحتها في مكان واحد.';

  @override
  String get diagnoseEmptyTitle => 'تشخيص النباتات';

  @override
  String get diagnoseEmptyBody =>
      'صوّر ورقة نبات لبدء التشخيص. سيصبح التشخيص متاحاً بعد ربط نموذج أمراض النباتات.';

  @override
  String get libraryEmptyTitle => 'مكتبة النباتات';

  @override
  String get libraryEmptyBody =>
      'ستظهر هنا معلومات النباتات والأمراض الزراعية.';

  @override
  String get historyEmptyTitle => 'سجل التشخيص';

  @override
  String get historyEmptyBody => 'ستظهر هنا تشخيصاتك المحفوظة.';

  @override
  String get assistantEmptyTitle => 'المساعد الزراعي';

  @override
  String get assistantEmptyBody => 'يحتاج المساعد إلى اتصال بالإنترنت.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsInfoTitle => 'معلومات التطبيق';

  @override
  String get settingsVersion => 'الإصدار';

  @override
  String get settingsResetOnboarding => 'إعادة عرض التعريف';

  @override
  String get settingsResetOnboardingSuccess =>
      'تمت إعادة ضبط شاشة الترحيب. سيتم عرضها عند إعادة التشغيل.';

  @override
  String get settingsAdminPanel => 'لوحة التحكم (Admin)';

  @override
  String get themeSystem => 'حسب الجهاز';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String formatDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get onboardingWelcomeTitle => 'مرحباً بك في الخبير الزراعي';

  @override
  String get onboardingWelcomeBody => 'شريكك الذكي لحماية محاصيلك.';

  @override
  String get onboardingDiagnoseTitle => 'التشخيص الذكي دون إنترنت';

  @override
  String get onboardingDiagnoseBody =>
      'قم بتصوير أوراق النباتات وسيقوم الذكاء الاصطناعي بتشخيص الأمراض محلياً وبسرعة.';

  @override
  String get onboardingAssistantTitle => 'المساعد الزراعي الذكي';

  @override
  String get onboardingAssistantBody =>
      'اطرح أسئلتك الزراعية واحصل على إرشادات فورية من خبيرنا المدعوم بالذكاء الاصطناعي.';

  @override
  String get onboardingLibraryTitle => 'موسوعة المعرفة';

  @override
  String get onboardingLibraryBody =>
      'تصفح قاعدة بيانات واسعة من النباتات والأمراض وطرق العلاج والوقاية.';

  @override
  String get onboardingActionStart => 'ابدأ الآن';

  @override
  String get onboardingActionSkip => 'تخطي';

  @override
  String get onboardingActionNext => 'التالي';

  @override
  String get adminTitle => 'لوحة التحكم';

  @override
  String get adminStatsTitle => 'إحصائيات قاعدة البيانات';

  @override
  String get adminPlants => 'النباتات';

  @override
  String get adminDiseases => 'الأمراض';

  @override
  String get adminSessions => 'الجلسات';

  @override
  String get adminRecentLogs => 'سجل العمليات الأخير';

  @override
  String get adminNoActivities => 'لا توجد نشاطات أخيرة';

  @override
  String get adminQuickActions => 'إجراءات سريعة';

  @override
  String get adminAddPlant => 'إضافة نبات';

  @override
  String get adminAddDisease => 'إضافة مرض';

  @override
  String get adminManageUsers => 'إدارة المستخدمين';

  @override
  String get adminSystemLogs => 'سجل النظام';

  @override
  String get adminAddPlantTitle => 'إضافة نبات جديد';

  @override
  String get adminEditPlantTitle => 'تعديل نبات';

  @override
  String get adminPlantNameAr => 'اسم النبات (بالعربية)';

  @override
  String get adminPlantNameEn => 'اسم النبات (بالإنجليزي)';

  @override
  String get adminScientificName => 'الاسم العلمي';

  @override
  String get adminPlantFamily => 'الفصيلة النباتية';

  @override
  String get adminOrigin => 'الموطن الأصلي';

  @override
  String get adminDescription => 'وصف عام';

  @override
  String get adminSave => 'حفظ البيانات';

  @override
  String get adminAddDiseaseTitle => 'إضافة مرض جديد';

  @override
  String get adminDiseaseNameAr => 'اسم المرض (بالعربية)';

  @override
  String get adminDiseaseNameEn => 'اسم المرض (بالإنجليزي)';

  @override
  String get adminAffectedPlants => 'النباتات المصابة';

  @override
  String get adminSeverity => 'مستوى الخطورة';

  @override
  String get adminSymptoms => 'وصف الأعراض';

  @override
  String get adminSuccessAdd => 'تمت العملية بنجاح';

  @override
  String get adminErrorSave => 'خطأ أثناء الحفظ';

  @override
  String get adminSelectPlant => 'يجب اختيار نبات واحد على الأقل';

  @override
  String get adminTreatments => 'العلاجات';

  @override
  String get adminPrevention => 'الوقاية';

  @override
  String get adminMedications => 'الأدوية';

  @override
  String get adminAddTreatment => 'إضافة علاج';

  @override
  String get adminAddPrevention => 'إضافة وقاية';

  @override
  String get adminAddMedication => 'إضافة دواء';

  @override
  String get adminTreatmentApplication => 'طريقة الاستخدام';

  @override
  String get adminTreatmentDosage => 'الجرعة';

  @override
  String get adminPreventionSteps => 'خطوات التنفيذ';

  @override
  String get adminManageDiseaseDetails => 'إدارة تفاصيل المرض';

  @override
  String get adminSelectTreatmentLink => 'اختر علاجاً لربطه';

  @override
  String get adminSelectPreventionLink => 'اختر وقاية لربطها';

  @override
  String get adminMedicineScientificName => 'الاسم العلمي (بالعربية)';

  @override
  String get adminMedicineGenericNameEn => 'الاسم العلمي (بالإنجليزي)';

  @override
  String get adminMedicineActiveIngredient => 'المادة الفعالة';

  @override
  String get adminLocalNames => 'الأسماء المحلية';

  @override
  String get adminPlantType => 'نوع النبات';

  @override
  String get adminClimate => 'المناخ المفضل';

  @override
  String get adminSoilType => 'التربة المفضلة';

  @override
  String get adminIrrigation => 'احتياجات الري';

  @override
  String get adminDiseaseCategory => 'تصنيف المرض';

  @override
  String get adminAffectedParts => 'الأجزاء المصابة';

  @override
  String get adminFavorableConditions => 'الظروف الملائمة';

  @override
  String get adminTransmission => 'طريقة الانتقال';

  @override
  String get adminTreatmentType => 'نوع العلاج';

  @override
  String get adminTreatmentMechanism => 'آلية العمل';

  @override
  String get adminTreatmentExpectedResults => 'النتائج المتوقعة';

  @override
  String get adminSafetyInfo => 'معلومات السلامة';

  @override
  String get adminTreatmentFrequency => 'تكرار العلاج';

  @override
  String get adminTreatmentTiming => 'توقيت العلاج';

  @override
  String get adminPrecautions => 'الاحتياطات';

  @override
  String get adminPreventionType => 'نوع الوقاية';

  @override
  String get adminSelectDiseases => 'اختر الأمراض';

  @override
  String get adminMedicineTradeNameAr => 'الاسم التجاري (بالعربية)';

  @override
  String get adminMedicineTradeNameEn => 'الاسم التجاري (بالإنجليزي)';

  @override
  String get adminMedicineManufacturer => 'الشركة المصنعة';

  @override
  String get adminMedicineFormulation => 'التركيبة';

  @override
  String get adminMedicineConcentration => 'التركيز';

  @override
  String get adminTreatmentMethod => 'طريقة العلاج';

  @override
  String get adminMedicinePHI => 'فترة ما قبل الحصاد (PHI)';
}
