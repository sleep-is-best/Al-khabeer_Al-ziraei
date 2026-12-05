// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Agricultural Expert';

  @override
  String get navHome => 'Home';

  @override
  String get navDiagnose => 'Diagnose';

  @override
  String get navLibrary => 'Plant library';

  @override
  String get navHistory => 'History';

  @override
  String get navAssistant => 'Assistant';

  @override
  String get diagnoseAnalyzingTitle => 'Analyzing plant leaf...';

  @override
  String get diagnoseCaptureTitle => 'Capture a photo for diagnosis';

  @override
  String get diagnoseAnalyzingBody =>
      'We are using AI to identify the disease with high accuracy.';

  @override
  String get diagnoseCaptureBody =>
      'Place the plant leaf in the center of the frame for the most accurate results.';

  @override
  String get diagnoseActionCapture => 'Capture Photo Now';

  @override
  String get diagnoseActionGallery => 'Choose from Gallery';

  @override
  String get resultsTitle => 'Smart Diagnosis Details';

  @override
  String resultsConfidence(Object percentage) {
    return '$percentage% Accuracy';
  }

  @override
  String resultsAnalysis(Object disease) {
    return 'Our AI analysis suggests that this plant may be affected by $disease. Please consult a local agricultural expert to confirm proper treatment.';
  }

  @override
  String get resultsActionsTitle => 'Recommended Actions';

  @override
  String get resultsActionWaterTitle => 'Watering Regulation';

  @override
  String get resultsActionWaterBody =>
      'Ensure soil is moist but not waterlogged.';

  @override
  String get resultsActionSunTitle => 'Sunlight Monitoring';

  @override
  String get resultsActionSunBody =>
      'Avoid direct midday sun if leaves are scorched.';

  @override
  String get resultsActionSafetyTitle => 'General Protection';

  @override
  String get resultsActionSafetyBody =>
      'Isolate affected plants to prevent spread.';

  @override
  String get resultsBack => 'Back to Scanner';

  @override
  String get homeServicesTitle => 'Agricultural Services';

  @override
  String get homeLibraryTitle => 'Comprehensive Library';

  @override
  String get homeLibraryBody => 'Browse plants & diseases';

  @override
  String get homeAssistantTitle => 'AI Expert';

  @override
  String get homeAssistantBody => 'Instant direct chat';

  @override
  String get homeHistoryTitle => 'Diagnosis History';

  @override
  String get homeHistoryBody => 'Your previous results';

  @override
  String get homeAnalyticsTitle => 'Analytics';

  @override
  String get homeAnalyticsBody => 'Data analysis';

  @override
  String get homeStartDiagnoseTitle => 'Start Instant Diagnosis';

  @override
  String get homeStartDiagnoseBody =>
      'Use AI to detect diseases & treat them with one click.';

  @override
  String get homeStartDiagnoseAction => 'Open Camera';

  @override
  String get assistantHint => 'Ask about plant diseases...';

  @override
  String assistantBotGreeting(Object text) {
    return 'I am your agricultural expert. I have received your question about \"$text\". I will review my agricultural database and provide the best advice for you.';
  }

  @override
  String get assistantSuggestion1 => 'How to treat wheat rust?';

  @override
  String get assistantSuggestion2 => 'Tomato watering tips';

  @override
  String get assistantSuggestion3 => 'Tree insect control';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get homeWelcomeTitle => 'Welcome to Agricultural Expert';

  @override
  String get homeWelcomeBody =>
      'Examine your plants and track their health in one place.';

  @override
  String get diagnoseEmptyTitle => 'Plant diagnosis';

  @override
  String get diagnoseEmptyBody =>
      'Photograph a leaf to start a diagnosis. Diagnosis becomes available once a plant disease model is connected.';

  @override
  String get libraryEmptyTitle => 'Plant library';

  @override
  String get libraryEmptyBody =>
      'Plant and disease information will appear here.';

  @override
  String get historyEmptyTitle => 'Diagnosis history';

  @override
  String get historyEmptyBody => 'Your saved diagnoses will appear here.';

  @override
  String get assistantEmptyTitle => 'Agricultural assistant';

  @override
  String get assistantEmptyBody =>
      'The assistant needs an internet connection.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsInfoTitle => 'App Information';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsResetOnboarding => 'Reset Onboarding';

  @override
  String get settingsResetOnboardingSuccess =>
      'Onboarding has been reset. It will show on next restart.';

  @override
  String get settingsAdminPanel => 'Admin Dashboard';

  @override
  String get themeSystem => 'Follow device';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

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
  String get onboardingWelcomeTitle => 'Welcome to Agricultural Expert';

  @override
  String get onboardingWelcomeBody =>
      'Your smart partner to protect your crops.';

  @override
  String get onboardingDiagnoseTitle => 'Smart Offline Diagnosis';

  @override
  String get onboardingDiagnoseBody =>
      'Photograph plant leaves and the AI will diagnose diseases locally and quickly.';

  @override
  String get onboardingAssistantTitle => 'Smart Agricultural Assistant';

  @override
  String get onboardingAssistantBody =>
      'Ask your agricultural questions and get instant guidance from our AI-powered expert.';

  @override
  String get onboardingLibraryTitle => 'Knowledge Encyclopedia';

  @override
  String get onboardingLibraryBody =>
      'Browse a vast database of plants, diseases, treatment, and prevention methods.';

  @override
  String get onboardingActionStart => 'Start Now';

  @override
  String get onboardingActionSkip => 'Skip';

  @override
  String get onboardingActionNext => 'Next';

  @override
  String get adminTitle => 'Admin Console';

  @override
  String get adminStatsTitle => 'Database Statistics';

  @override
  String get adminPlants => 'Plants';

  @override
  String get adminDiseases => 'Diseases';

  @override
  String get adminSessions => 'Sessions';

  @override
  String get adminRecentLogs => 'Recent Audit Logs';

  @override
  String get adminNoActivities => 'No recent activities';

  @override
  String get adminQuickActions => 'Quick Actions';

  @override
  String get adminAddPlant => 'Add Plant';

  @override
  String get adminAddDisease => 'Add Disease';

  @override
  String get adminManageUsers => 'Manage Users';

  @override
  String get adminSystemLogs => 'System Logs';

  @override
  String get adminAddPlantTitle => 'Add New Plant';

  @override
  String get adminEditPlantTitle => 'Edit Plant';

  @override
  String get adminPlantNameAr => 'Plant Name (Arabic)';

  @override
  String get adminPlantNameEn => 'Plant Name (English)';

  @override
  String get adminScientificName => 'Scientific Name';

  @override
  String get adminPlantFamily => 'Plant Family';

  @override
  String get adminOrigin => 'Origin';

  @override
  String get adminDescription => 'General Description';

  @override
  String get adminSave => 'Save Data';

  @override
  String get adminAddDiseaseTitle => 'Add New Disease';

  @override
  String get adminDiseaseNameAr => 'Disease Name (Arabic)';

  @override
  String get adminDiseaseNameEn => 'Disease Name (English)';

  @override
  String get adminAffectedPlants => 'Affected Plants';

  @override
  String get adminSeverity => 'Severity Level';

  @override
  String get adminSymptoms => 'Symptoms Description';

  @override
  String get adminSuccessAdd => 'Operation successful';

  @override
  String get adminErrorSave => 'Error during save';

  @override
  String get adminSelectPlant => 'At least one plant must be selected';

  @override
  String get adminTreatments => 'Treatments';

  @override
  String get adminPrevention => 'Prevention';

  @override
  String get adminMedications => 'Medications';

  @override
  String get adminAddTreatment => 'Add Treatment';

  @override
  String get adminAddPrevention => 'Add Prevention';

  @override
  String get adminAddMedication => 'Add Medication';

  @override
  String get adminTreatmentApplication => 'Application Method';

  @override
  String get adminTreatmentDosage => 'Dosage';

  @override
  String get adminPreventionSteps => 'Implementation Steps';

  @override
  String get adminManageDiseaseDetails => 'Manage Disease Details';

  @override
  String get adminSelectTreatmentLink => 'Select Treatment to Link';

  @override
  String get adminSelectPreventionLink => 'Select Prevention to Link';

  @override
  String get adminMedicineScientificName => 'Generic Name (Arabic)';

  @override
  String get adminMedicineGenericNameEn => 'Generic Name (English)';

  @override
  String get adminMedicineActiveIngredient => 'Active Ingredient';

  @override
  String get adminLocalNames => 'Local Names';

  @override
  String get adminPlantType => 'Plant Type';

  @override
  String get adminClimate => 'Preferred Climate';

  @override
  String get adminSoilType => 'Preferred Soil';

  @override
  String get adminIrrigation => 'Irrigation Needs';

  @override
  String get adminDiseaseCategory => 'Disease Category';

  @override
  String get adminAffectedParts => 'Affected Parts';

  @override
  String get adminFavorableConditions => 'Favorable Conditions';

  @override
  String get adminTransmission => 'Transmission Method';

  @override
  String get adminTreatmentType => 'Treatment Type';

  @override
  String get adminTreatmentMechanism => 'Mechanism of Action';

  @override
  String get adminTreatmentExpectedResults => 'Expected Results';

  @override
  String get adminSafetyInfo => 'Safety Information';

  @override
  String get adminTreatmentFrequency => 'Treatment Frequency';

  @override
  String get adminTreatmentTiming => 'Treatment Timing';

  @override
  String get adminPrecautions => 'Precautions';

  @override
  String get adminPreventionType => 'Prevention Type';

  @override
  String get adminSelectDiseases => 'Select Diseases';

  @override
  String get adminMedicineTradeNameAr => 'Trade Name (Arabic)';

  @override
  String get adminMedicineTradeNameEn => 'Trade Name (English)';

  @override
  String get adminMedicineManufacturer => 'Manufacturer';

  @override
  String get adminMedicineFormulation => 'Formulation';

  @override
  String get adminMedicineConcentration => 'Concentration';

  @override
  String get adminTreatmentMethod => 'Treatment Method';

  @override
  String get adminMedicinePHI => 'Pre-Harvest Interval (PHI)';
}
