import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Agricultural Expert'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navDiagnose.
  ///
  /// In en, this message translates to:
  /// **'Diagnose'**
  String get navDiagnose;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Plant library'**
  String get navLibrary;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get navAssistant;

  /// No description provided for @diagnoseAnalyzingTitle.
  ///
  /// In en, this message translates to:
  /// **'Analyzing plant leaf...'**
  String get diagnoseAnalyzingTitle;

  /// No description provided for @diagnoseCaptureTitle.
  ///
  /// In en, this message translates to:
  /// **'Capture a photo for diagnosis'**
  String get diagnoseCaptureTitle;

  /// No description provided for @diagnoseAnalyzingBody.
  ///
  /// In en, this message translates to:
  /// **'We are using AI to identify the disease with high accuracy.'**
  String get diagnoseAnalyzingBody;

  /// No description provided for @diagnoseCaptureBody.
  ///
  /// In en, this message translates to:
  /// **'Place the plant leaf in the center of the frame for the most accurate results.'**
  String get diagnoseCaptureBody;

  /// No description provided for @diagnoseActionCapture.
  ///
  /// In en, this message translates to:
  /// **'Capture Photo Now'**
  String get diagnoseActionCapture;

  /// No description provided for @diagnoseActionGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get diagnoseActionGallery;

  /// No description provided for @resultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Diagnosis Details'**
  String get resultsTitle;

  /// No description provided for @resultsConfidence.
  ///
  /// In en, this message translates to:
  /// **'{percentage}% Accuracy'**
  String resultsConfidence(Object percentage);

  /// No description provided for @resultsAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Our AI analysis suggests that this plant may be affected by {disease}. Please consult a local agricultural expert to confirm proper treatment.'**
  String resultsAnalysis(Object disease);

  /// No description provided for @resultsActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended Actions'**
  String get resultsActionsTitle;

  /// No description provided for @resultsActionWaterTitle.
  ///
  /// In en, this message translates to:
  /// **'Watering Regulation'**
  String get resultsActionWaterTitle;

  /// No description provided for @resultsActionWaterBody.
  ///
  /// In en, this message translates to:
  /// **'Ensure soil is moist but not waterlogged.'**
  String get resultsActionWaterBody;

  /// No description provided for @resultsActionSunTitle.
  ///
  /// In en, this message translates to:
  /// **'Sunlight Monitoring'**
  String get resultsActionSunTitle;

  /// No description provided for @resultsActionSunBody.
  ///
  /// In en, this message translates to:
  /// **'Avoid direct midday sun if leaves are scorched.'**
  String get resultsActionSunBody;

  /// No description provided for @resultsActionSafetyTitle.
  ///
  /// In en, this message translates to:
  /// **'General Protection'**
  String get resultsActionSafetyTitle;

  /// No description provided for @resultsActionSafetyBody.
  ///
  /// In en, this message translates to:
  /// **'Isolate affected plants to prevent spread.'**
  String get resultsActionSafetyBody;

  /// No description provided for @resultsBack.
  ///
  /// In en, this message translates to:
  /// **'Back to Scanner'**
  String get resultsBack;

  /// No description provided for @homeServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Agricultural Services'**
  String get homeServicesTitle;

  /// No description provided for @homeLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive Library'**
  String get homeLibraryTitle;

  /// No description provided for @homeLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Browse plants & diseases'**
  String get homeLibraryBody;

  /// No description provided for @homeAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Expert'**
  String get homeAssistantTitle;

  /// No description provided for @homeAssistantBody.
  ///
  /// In en, this message translates to:
  /// **'Instant direct chat'**
  String get homeAssistantBody;

  /// No description provided for @homeHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis History'**
  String get homeHistoryTitle;

  /// No description provided for @homeHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Your previous results'**
  String get homeHistoryBody;

  /// No description provided for @homeAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get homeAnalyticsTitle;

  /// No description provided for @homeAnalyticsBody.
  ///
  /// In en, this message translates to:
  /// **'Data analysis'**
  String get homeAnalyticsBody;

  /// No description provided for @homeStartDiagnoseTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Instant Diagnosis'**
  String get homeStartDiagnoseTitle;

  /// No description provided for @homeStartDiagnoseBody.
  ///
  /// In en, this message translates to:
  /// **'Use AI to detect diseases & treat them with one click.'**
  String get homeStartDiagnoseBody;

  /// No description provided for @homeStartDiagnoseAction.
  ///
  /// In en, this message translates to:
  /// **'Open Camera'**
  String get homeStartDiagnoseAction;

  /// No description provided for @assistantHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about plant diseases...'**
  String get assistantHint;

  /// No description provided for @assistantBotGreeting.
  ///
  /// In en, this message translates to:
  /// **'I am your agricultural expert. I have received your question about \"{text}\". I will review my agricultural database and provide the best advice for you.'**
  String assistantBotGreeting(Object text);

  /// No description provided for @assistantSuggestion1.
  ///
  /// In en, this message translates to:
  /// **'How to treat wheat rust?'**
  String get assistantSuggestion1;

  /// No description provided for @assistantSuggestion2.
  ///
  /// In en, this message translates to:
  /// **'Tomato watering tips'**
  String get assistantSuggestion2;

  /// No description provided for @assistantSuggestion3.
  ///
  /// In en, this message translates to:
  /// **'Tree insect control'**
  String get assistantSuggestion3;

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTooltip;

  /// No description provided for @homeWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Agricultural Expert'**
  String get homeWelcomeTitle;

  /// No description provided for @homeWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Examine your plants and track their health in one place.'**
  String get homeWelcomeBody;

  /// No description provided for @diagnoseEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Plant diagnosis'**
  String get diagnoseEmptyTitle;

  /// No description provided for @diagnoseEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Photograph a leaf to start a diagnosis. Diagnosis becomes available once a plant disease model is connected.'**
  String get diagnoseEmptyBody;

  /// No description provided for @libraryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Plant library'**
  String get libraryEmptyTitle;

  /// No description provided for @libraryEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Plant and disease information will appear here.'**
  String get libraryEmptyBody;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnosis history'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your saved diagnoses will appear here.'**
  String get historyEmptyBody;

  /// No description provided for @assistantEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Agricultural assistant'**
  String get assistantEmptyTitle;

  /// No description provided for @assistantEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'The assistant needs an internet connection.'**
  String get assistantEmptyBody;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'App Information'**
  String get settingsInfoTitle;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsResetOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Reset Onboarding'**
  String get settingsResetOnboarding;

  /// No description provided for @settingsResetOnboardingSuccess.
  ///
  /// In en, this message translates to:
  /// **'Onboarding has been reset. It will show on next restart.'**
  String get settingsResetOnboardingSuccess;

  /// No description provided for @settingsAdminPanel.
  ///
  /// In en, this message translates to:
  /// **'Admin Dashboard'**
  String get settingsAdminPanel;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow device'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @formatDate.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String formatDate(DateTime date);

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Agricultural Expert'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Your smart partner to protect your crops.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingDiagnoseTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Offline Diagnosis'**
  String get onboardingDiagnoseTitle;

  /// No description provided for @onboardingDiagnoseBody.
  ///
  /// In en, this message translates to:
  /// **'Photograph plant leaves and the AI will diagnose diseases locally and quickly.'**
  String get onboardingDiagnoseBody;

  /// No description provided for @onboardingAssistantTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Agricultural Assistant'**
  String get onboardingAssistantTitle;

  /// No description provided for @onboardingAssistantBody.
  ///
  /// In en, this message translates to:
  /// **'Ask your agricultural questions and get instant guidance from our AI-powered expert.'**
  String get onboardingAssistantBody;

  /// No description provided for @onboardingLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Knowledge Encyclopedia'**
  String get onboardingLibraryTitle;

  /// No description provided for @onboardingLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Browse a vast database of plants, diseases, treatment, and prevention methods.'**
  String get onboardingLibraryBody;

  /// No description provided for @onboardingActionStart.
  ///
  /// In en, this message translates to:
  /// **'Start Now'**
  String get onboardingActionStart;

  /// No description provided for @onboardingActionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingActionSkip;

  /// No description provided for @onboardingActionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingActionNext;

  /// No description provided for @adminTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Console'**
  String get adminTitle;

  /// No description provided for @adminStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Database Statistics'**
  String get adminStatsTitle;

  /// No description provided for @adminPlants.
  ///
  /// In en, this message translates to:
  /// **'Plants'**
  String get adminPlants;

  /// No description provided for @adminDiseases.
  ///
  /// In en, this message translates to:
  /// **'Diseases'**
  String get adminDiseases;

  /// No description provided for @adminSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get adminSessions;

  /// No description provided for @adminRecentLogs.
  ///
  /// In en, this message translates to:
  /// **'Recent Audit Logs'**
  String get adminRecentLogs;

  /// No description provided for @adminNoActivities.
  ///
  /// In en, this message translates to:
  /// **'No recent activities'**
  String get adminNoActivities;

  /// No description provided for @adminQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get adminQuickActions;

  /// No description provided for @adminAddPlant.
  ///
  /// In en, this message translates to:
  /// **'Add Plant'**
  String get adminAddPlant;

  /// No description provided for @adminAddDisease.
  ///
  /// In en, this message translates to:
  /// **'Add Disease'**
  String get adminAddDisease;

  /// No description provided for @adminManageUsers.
  ///
  /// In en, this message translates to:
  /// **'Manage Users'**
  String get adminManageUsers;

  /// No description provided for @adminSystemLogs.
  ///
  /// In en, this message translates to:
  /// **'System Logs'**
  String get adminSystemLogs;

  /// No description provided for @adminAddPlantTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Plant'**
  String get adminAddPlantTitle;

  /// No description provided for @adminEditPlantTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Plant'**
  String get adminEditPlantTitle;

  /// No description provided for @adminPlantNameAr.
  ///
  /// In en, this message translates to:
  /// **'Plant Name (Arabic)'**
  String get adminPlantNameAr;

  /// No description provided for @adminPlantNameEn.
  ///
  /// In en, this message translates to:
  /// **'Plant Name (English)'**
  String get adminPlantNameEn;

  /// No description provided for @adminScientificName.
  ///
  /// In en, this message translates to:
  /// **'Scientific Name'**
  String get adminScientificName;

  /// No description provided for @adminPlantFamily.
  ///
  /// In en, this message translates to:
  /// **'Plant Family'**
  String get adminPlantFamily;

  /// No description provided for @adminOrigin.
  ///
  /// In en, this message translates to:
  /// **'Origin'**
  String get adminOrigin;

  /// No description provided for @adminDescription.
  ///
  /// In en, this message translates to:
  /// **'General Description'**
  String get adminDescription;

  /// No description provided for @adminSave.
  ///
  /// In en, this message translates to:
  /// **'Save Data'**
  String get adminSave;

  /// No description provided for @adminAddDiseaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Disease'**
  String get adminAddDiseaseTitle;

  /// No description provided for @adminDiseaseNameAr.
  ///
  /// In en, this message translates to:
  /// **'Disease Name (Arabic)'**
  String get adminDiseaseNameAr;

  /// No description provided for @adminDiseaseNameEn.
  ///
  /// In en, this message translates to:
  /// **'Disease Name (English)'**
  String get adminDiseaseNameEn;

  /// No description provided for @adminAffectedPlants.
  ///
  /// In en, this message translates to:
  /// **'Affected Plants'**
  String get adminAffectedPlants;

  /// No description provided for @adminSeverity.
  ///
  /// In en, this message translates to:
  /// **'Severity Level'**
  String get adminSeverity;

  /// No description provided for @adminSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms Description'**
  String get adminSymptoms;

  /// No description provided for @adminSuccessAdd.
  ///
  /// In en, this message translates to:
  /// **'Operation successful'**
  String get adminSuccessAdd;

  /// No description provided for @adminErrorSave.
  ///
  /// In en, this message translates to:
  /// **'Error during save'**
  String get adminErrorSave;

  /// No description provided for @adminSelectPlant.
  ///
  /// In en, this message translates to:
  /// **'At least one plant must be selected'**
  String get adminSelectPlant;

  /// No description provided for @adminTreatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get adminTreatments;

  /// No description provided for @adminPrevention.
  ///
  /// In en, this message translates to:
  /// **'Prevention'**
  String get adminPrevention;

  /// No description provided for @adminMedications.
  ///
  /// In en, this message translates to:
  /// **'Medications'**
  String get adminMedications;

  /// No description provided for @adminAddTreatment.
  ///
  /// In en, this message translates to:
  /// **'Add Treatment'**
  String get adminAddTreatment;

  /// No description provided for @adminAddPrevention.
  ///
  /// In en, this message translates to:
  /// **'Add Prevention'**
  String get adminAddPrevention;

  /// No description provided for @adminAddMedication.
  ///
  /// In en, this message translates to:
  /// **'Add Medication'**
  String get adminAddMedication;

  /// No description provided for @adminTreatmentApplication.
  ///
  /// In en, this message translates to:
  /// **'Application Method'**
  String get adminTreatmentApplication;

  /// No description provided for @adminTreatmentDosage.
  ///
  /// In en, this message translates to:
  /// **'Dosage'**
  String get adminTreatmentDosage;

  /// No description provided for @adminPreventionSteps.
  ///
  /// In en, this message translates to:
  /// **'Implementation Steps'**
  String get adminPreventionSteps;

  /// No description provided for @adminManageDiseaseDetails.
  ///
  /// In en, this message translates to:
  /// **'Manage Disease Details'**
  String get adminManageDiseaseDetails;

  /// No description provided for @adminSelectTreatmentLink.
  ///
  /// In en, this message translates to:
  /// **'Select Treatment to Link'**
  String get adminSelectTreatmentLink;

  /// No description provided for @adminSelectPreventionLink.
  ///
  /// In en, this message translates to:
  /// **'Select Prevention to Link'**
  String get adminSelectPreventionLink;

  /// No description provided for @adminMedicineScientificName.
  ///
  /// In en, this message translates to:
  /// **'Generic Name (Arabic)'**
  String get adminMedicineScientificName;

  /// No description provided for @adminMedicineGenericNameEn.
  ///
  /// In en, this message translates to:
  /// **'Generic Name (English)'**
  String get adminMedicineGenericNameEn;

  /// No description provided for @adminMedicineActiveIngredient.
  ///
  /// In en, this message translates to:
  /// **'Active Ingredient'**
  String get adminMedicineActiveIngredient;

  /// No description provided for @adminLocalNames.
  ///
  /// In en, this message translates to:
  /// **'Local Names'**
  String get adminLocalNames;

  /// No description provided for @adminPlantType.
  ///
  /// In en, this message translates to:
  /// **'Plant Type'**
  String get adminPlantType;

  /// No description provided for @adminClimate.
  ///
  /// In en, this message translates to:
  /// **'Preferred Climate'**
  String get adminClimate;

  /// No description provided for @adminSoilType.
  ///
  /// In en, this message translates to:
  /// **'Preferred Soil'**
  String get adminSoilType;

  /// No description provided for @adminIrrigation.
  ///
  /// In en, this message translates to:
  /// **'Irrigation Needs'**
  String get adminIrrigation;

  /// No description provided for @adminDiseaseCategory.
  ///
  /// In en, this message translates to:
  /// **'Disease Category'**
  String get adminDiseaseCategory;

  /// No description provided for @adminAffectedParts.
  ///
  /// In en, this message translates to:
  /// **'Affected Parts'**
  String get adminAffectedParts;

  /// No description provided for @adminFavorableConditions.
  ///
  /// In en, this message translates to:
  /// **'Favorable Conditions'**
  String get adminFavorableConditions;

  /// No description provided for @adminTransmission.
  ///
  /// In en, this message translates to:
  /// **'Transmission Method'**
  String get adminTransmission;

  /// No description provided for @adminTreatmentType.
  ///
  /// In en, this message translates to:
  /// **'Treatment Type'**
  String get adminTreatmentType;

  /// No description provided for @adminTreatmentMechanism.
  ///
  /// In en, this message translates to:
  /// **'Mechanism of Action'**
  String get adminTreatmentMechanism;

  /// No description provided for @adminTreatmentExpectedResults.
  ///
  /// In en, this message translates to:
  /// **'Expected Results'**
  String get adminTreatmentExpectedResults;

  /// No description provided for @adminSafetyInfo.
  ///
  /// In en, this message translates to:
  /// **'Safety Information'**
  String get adminSafetyInfo;

  /// No description provided for @adminTreatmentFrequency.
  ///
  /// In en, this message translates to:
  /// **'Treatment Frequency'**
  String get adminTreatmentFrequency;

  /// No description provided for @adminTreatmentTiming.
  ///
  /// In en, this message translates to:
  /// **'Treatment Timing'**
  String get adminTreatmentTiming;

  /// No description provided for @adminPrecautions.
  ///
  /// In en, this message translates to:
  /// **'Precautions'**
  String get adminPrecautions;

  /// No description provided for @adminPreventionType.
  ///
  /// In en, this message translates to:
  /// **'Prevention Type'**
  String get adminPreventionType;

  /// No description provided for @adminSelectDiseases.
  ///
  /// In en, this message translates to:
  /// **'Select Diseases'**
  String get adminSelectDiseases;

  /// No description provided for @adminMedicineTradeNameAr.
  ///
  /// In en, this message translates to:
  /// **'Trade Name (Arabic)'**
  String get adminMedicineTradeNameAr;

  /// No description provided for @adminMedicineTradeNameEn.
  ///
  /// In en, this message translates to:
  /// **'Trade Name (English)'**
  String get adminMedicineTradeNameEn;

  /// No description provided for @adminMedicineManufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get adminMedicineManufacturer;

  /// No description provided for @adminMedicineFormulation.
  ///
  /// In en, this message translates to:
  /// **'Formulation'**
  String get adminMedicineFormulation;

  /// No description provided for @adminMedicineConcentration.
  ///
  /// In en, this message translates to:
  /// **'Concentration'**
  String get adminMedicineConcentration;

  /// No description provided for @adminTreatmentMethod.
  ///
  /// In en, this message translates to:
  /// **'Treatment Method'**
  String get adminTreatmentMethod;

  /// No description provided for @adminMedicinePHI.
  ///
  /// In en, this message translates to:
  /// **'Pre-Harvest Interval (PHI)'**
  String get adminMedicinePHI;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
