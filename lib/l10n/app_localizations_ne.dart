// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get appName => 'LifeJP';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get whatWouldYouLikeToDo => 'What would you like to do?';

  @override
  String get home => 'Home';

  @override
  String get visaChecker => 'Visa Checker';

  @override
  String get visaCheckerDesc => 'Check your residence status';

  @override
  String get hospitalGuide => 'Hospital Guide';

  @override
  String get hospitalGuideDesc => 'Find a hospital nearby';

  @override
  String get salaryCalculator => 'Salary Calculator';

  @override
  String get salaryCalculatorDesc => 'Calculate your take-home pay';

  @override
  String get calculate => 'Calculate';

  @override
  String get result => 'Result';

  @override
  String get calculateTakeHome => 'Calculate Take-Home Pay';

  @override
  String get calculateFromJuminzei => 'Estimate Income from Resident Tax';

  @override
  String get tabTakeHome => 'Take-Home Pay';

  @override
  String get tabJuminzei => 'Resident Tax';

  @override
  String get salaryType => 'Salary Type';

  @override
  String get salaryTypeMonthly => 'Monthly';

  @override
  String get salaryTypeHourly => 'Hourly';

  @override
  String get salaryTypeDaily => 'Daily';

  @override
  String get salaryTypeAnnual => 'Annual';

  @override
  String get monthlyIncome => 'Monthly Income (excl. commute)';

  @override
  String get commuteAllowance => 'Commute Allowance (tax-free)';

  @override
  String get dependents => 'Number of Dependents';

  @override
  String get age => 'Age';

  @override
  String get monthlyJuminzei => 'Monthly Resident Tax';

  @override
  String get prefecture => 'Prefecture';

  @override
  String get juminzeiNote =>
      'Enter the resident tax amount shown on your pay slip. We\'ll estimate last year\'s income.';

  @override
  String get calculateAnnualIncome => 'Estimate Annual Income';

  @override
  String get takeHomePay => 'Estimated Take-Home Pay';

  @override
  String get totalSalary => 'Gross Salary';

  @override
  String get healthInsurance => 'Health Insurance';

  @override
  String get pension => 'Pension';

  @override
  String get employmentInsurance => 'Employment Insurance';

  @override
  String get careInsurance => 'Care Insurance';

  @override
  String get incomeTax => 'Income Tax';

  @override
  String get residentTax => 'Resident Tax (est.)';

  @override
  String get consultTaxAccountant => 'Consult a Tax Accountant';

  @override
  String get disclaimer =>
      'This result is an estimate only. Please consult a tax accountant for accurate information.';

  @override
  String get estimatedAnnualIncome => 'Estimated Annual Income (last year)';

  @override
  String get estimatedMonthlyIncome => 'Estimated Monthly Income';

  @override
  String get annualJuminzeiTotal => 'Total Annual Resident Tax';

  @override
  String get shotokuwari => 'Income-based portion (10%)';

  @override
  String get kintouwari => 'Per capita portion (fixed)';

  @override
  String get taxableIncome => 'Taxable Income (est.)';

  @override
  String get salaryDeduction => 'Salary Income Deduction (est.)';

  @override
  String get juminzeiDisclaimer =>
      'This result is an estimate only. Actual income may vary depending on deductions.';

  @override
  String get errorInvalidSalary => 'Please enter a valid salary amount';

  @override
  String get errorInvalidAge => 'Age must be between 15 and 80';

  @override
  String get errorInvalidDependents =>
      'Number of dependents must be between 0 and 10';

  @override
  String get errorInvalidJuminzei => 'Please enter a valid resident tax amount';

  @override
  String get preparing => 'Coming soon';

  @override
  String get visaSelectVisa => 'Select Residence Status';

  @override
  String get visaSearchHint => 'Search by visa name';

  @override
  String get visaNoResults => 'No matching visa types found';

  @override
  String get visaCategoryWork => 'Work';

  @override
  String get visaCategoryStatus => 'Status';

  @override
  String get visaCategoryActivity => 'Activity';

  @override
  String get visaWorkAllowed => 'Work permitted';

  @override
  String get visaWorkNotAllowed => 'Work not permitted';

  @override
  String get visaDetailTitle => 'Visa Details';

  @override
  String get visaNotFound => 'Visa type not found';

  @override
  String get visaCanDoTitle => 'What You Can and Cannot Do';

  @override
  String get visaWorkStatus => 'Work Status';

  @override
  String get visaSideJobTitle => 'Side Jobs / Part-time';

  @override
  String get visaSideJobAllowed => 'Allowed';

  @override
  String get visaSideJobNotAllowed => 'Not allowed';

  @override
  String get visaSideJobPermissionRequired => 'Permission required';

  @override
  String get visaSideJobPermissionNote =>
      'Permission for activities outside visa scope is required';

  @override
  String get visaDurationTitle => 'Duration Options';

  @override
  String get visaFaqTitle => 'FAQ';

  @override
  String get visaRequiredDocsTitle => 'Required Documents';

  @override
  String get visaDocsRenewalTab => 'Renewal';

  @override
  String get visaDocsChangeTab => 'Change of Status';

  @override
  String get visaDocsChangeNotApplicable =>
      'Not applicable for change of status';

  @override
  String get visaRegisterExpiration => 'Register Expiration Date';

  @override
  String get visaClientCardTitle => 'Visa Renewal Consultation';

  @override
  String get visaClientCardDesc =>
      'Immigration lawyers support visa renewal and change procedures';

  @override
  String get visaReminderTitle => 'Register Expiration Date';

  @override
  String get visaExpirationDate => 'Expiration Date';

  @override
  String get visaSelectDate => 'Select a date';

  @override
  String get visaNotificationTiming => 'Notification Timing';

  @override
  String get visaNotifyOneMonth => '1 month before';

  @override
  String get visaNotifyTwoWeeks => '2 weeks before';

  @override
  String get visaNotifyThreeDays => '3 days before';

  @override
  String get visaSave => 'Save';

  @override
  String get visaSavedSuccess => 'Expiration date saved';

  @override
  String get visaRegisteredSection => 'Registered Expiration Dates';

  @override
  String get visaNextNotification => 'Next Notification';

  @override
  String get visaErrorNoDate => 'Please select an expiration date';

  @override
  String get visaErrorNoNotification =>
      'Please select at least one notification timing';

  @override
  String get visaTableItem => 'Item';

  @override
  String get visaTableContent => 'Details';

  @override
  String get hospitalNearby => 'Find a hospital nearby';

  @override
  String get hospitalAll => 'All';

  @override
  String get hospitalGeneral => 'General';

  @override
  String get hospitalDental => 'Dental';

  @override
  String get hospitalPediatric => 'Pediatric';

  @override
  String get hospitalGynecology => 'Gynecology';

  @override
  String get hospitalMental => 'Mental Health';

  @override
  String get hospitalMultilingual => 'Multilingual';

  @override
  String get hospitalOpen => 'Open now';

  @override
  String get hospitalClosed => 'Closed';

  @override
  String get hospitalCall => 'Call';

  @override
  String get hospitalMap => 'View on map';

  @override
  String get hospitalEmergency => 'Emergency 119';

  @override
  String get hospitalLocationDenied => 'Please allow location access';

  @override
  String get hospitalLocationDeniedDesc =>
      'To search for nearby hospitals, please allow location access in your device settings.';

  @override
  String get hospitalOpenSettings => 'Open Settings';

  @override
  String get hospitalDisclaimer =>
      'Hospital information is sourced from Google Maps. Please contact the hospital directly for accurate hours and holidays.';

  @override
  String hospitalCount(int count) {
    return '$count results';
  }

  @override
  String get hospitalNoResults => 'No hospitals found in this area';

  @override
  String get hospitalEmergencyConfirmTitle => 'Call emergency services?';

  @override
  String get hospitalEmergencyConfirmBody => 'This will call 119.';

  @override
  String hospitalRadiusKm(int km) {
    return 'Within $km km';
  }

  @override
  String get hospitalCurrentlyOpen => 'Currently open';

  @override
  String get hospitalCurrentlyClosed => 'Currently closed';

  @override
  String hospitalDistanceFromHere(String distance) {
    return '$distance km from here';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String currencyRate(String rate, String code) {
    return '1 JPY = $rate $code';
  }

  @override
  String currencyConverted(String amount, String symbol) {
    return 'Approx. $amount $symbol';
  }

  @override
  String get currencyLoading => 'Loading rate...';

  @override
  String get currencyUnavailable => 'Rate unavailable';

  @override
  String get deductionTotal => 'कुल कटौती';

  @override
  String deductionTotalConverted(String amount, String symbol) {
    return 'लगभग $amount $symbol';
  }

  @override
  String get houseSim => 'घर किन्नुहोस्';

  @override
  String get houseSimSub => 'प्रारम्भिक लागत र ऋण गणना';

  @override
  String get initialCost => 'प्रारम्भिक लागत';

  @override
  String get loanCalc => 'ऋण गणना';

  @override
  String get annualTax => 'वार्षिक कर';

  @override
  String get propertyPrice => 'सम्पत्ति मूल्य';

  @override
  String get propertyType => 'सम्पत्ति प्रकार';

  @override
  String get newMansion => 'नयाँ मेन्सन';

  @override
  String get usedMansion => 'प्रयोग गरिएको मेन्सन';

  @override
  String get newHouse => 'नयाँ घर';

  @override
  String get usedHouse => 'प्रयोग गरिएको घर';

  @override
  String get brokerageFee => 'ब्रोकरेज शुल्क';

  @override
  String get registrationTax => 'दर्ता कर';

  @override
  String get stampTax => 'स्ट्याम्प कर';

  @override
  String get fireInsurance => 'अग्नि बीमा (10 वर्ष)';

  @override
  String get otherCosts => 'अन्य लागत';

  @override
  String get miscTotal => 'कुल लागत';

  @override
  String get grandTotal => 'सम्पत्ति मूल्य + लागत';

  @override
  String get loanAmount => 'ऋण रकम';

  @override
  String get annualRate => 'वार्षिक ब्याज';

  @override
  String get loanYears => 'ऋण अवधि';

  @override
  String get monthlyPayment => 'मासिक भुक्तानी';

  @override
  String get totalPayment => 'कुल भुक्तानी';

  @override
  String get totalInterest => 'कुल ब्याज';

  @override
  String get loanEligibility => 'विदेशी ऋण जाँच';

  @override
  String get fixedAssetTax => 'स्थिर सम्पत्ति कर';

  @override
  String get cityPlanningTax => 'सहरी योजना कर';

  @override
  String get annualTaxTotal => 'वार्षिक कर कुल';

  @override
  String get perMonth => 'प्रति महिना';

  @override
  String get variableRate => 'परिवर्तनशील ब्याज';

  @override
  String get fixedRate => 'स्थिर ब्याज';

  @override
  String get permanentResidency => 'स्थायी बसोबास';

  @override
  String get yearsEmployed => 'रोजगार वर्ष';

  @override
  String get residenceStatusLabel => 'बसोबास स्थिति';

  @override
  String get yearUnit => ' वर्ष';

  @override
  String get approxLabel => 'लगभग';

  @override
  String get loanEligibilityPermanentGood => 'जाँचमा अनुकूल';

  @override
  String get loanEligibilityPermanentCaution =>
      'स्थायी बसोबास बिना पनि ऋण लिन सकिन्छ';

  @override
  String get loanEligibilityEmployedGood => '3+ वर्ष: धेरै बैंकमा योग्य';

  @override
  String get loanEligibilityEmployedCaution => '3 वर्ष मुनि: जाँच कडा हुन सक्छ';

  @override
  String get loanEligibilityStatusGood => 'ऋणका लागि अनुकूल स्थिति';

  @override
  String get loanEligibilityStatusCaution => 'बसोबास अवधि प्रभाव पार्न सक्छ';

  @override
  String get loanEligibilityAgeGood => 'सामान्य उमेर दायरा भित्र';

  @override
  String get loanEligibilityAgeCaution => 'उमेरले सर्तहरू प्रभाव पार्न सक्छ';

  @override
  String get loanEligibilityDisclaimer =>
      'सन्दर्भ जानकारी मात्र। स्वीकृति ग्यारेन्टी छैन।';

  @override
  String get houseSimCostDisclaimer => 'ब्रोकरेज शुल्क कानूनी सीमा भित्र छ।';

  @override
  String get houseSimTaxDisclaimer => 'मूल्याङ्कन अनुमानित मात्र हो।';

  @override
  String get loanStatusPermanent => 'स्थायी बसोबास';

  @override
  String get loanStatusSpouse => 'जापानी पत्नी/पति';

  @override
  String get loanStatusLongTerm => 'दीर्घकालीन बसोबास';

  @override
  String get loanStatusWork => 'काम भिसा';

  @override
  String get loanStatusOther => 'अन्य';

  @override
  String get carSim => 'कार किन्नुहोस्';

  @override
  String get carSimSub => 'खरिद र मर्मत लागत गणना';

  @override
  String get carPurchase => 'खरिद लागत';

  @override
  String get carMaintenance => 'वार्षिक मर्मत';

  @override
  String get licenseGuide => 'लाइसense गाइड';

  @override
  String get carPrice => 'गाडी मूल्य';

  @override
  String get displacement => 'इन्जिन साइज';

  @override
  String get displacementKei => '660cc सम्म (Kei)';

  @override
  String get displacementUnder1000 => '1,000cc सम्म';

  @override
  String get displacementUnder1500 => '1,500cc सम्म';

  @override
  String get displacementUnder2000 => '2,000cc सम्म';

  @override
  String get displacementOver2000 => '2,001cc+';

  @override
  String get newOrUsed => 'नयाँ / पुरानो';

  @override
  String get newCar => 'नयाँ गाडी';

  @override
  String get usedCar => 'पुरानो गाडी';

  @override
  String get consumptionTax => 'उपभोग कर (10%)';

  @override
  String get automobileTax => 'सवारी कर (पहिलो वर्ष)';

  @override
  String get automobileTaxAnnual => 'सवारी कर';

  @override
  String get weightTax => 'तौल कर';

  @override
  String get compulsoryInsurance => 'अनिवार्य बीमा';

  @override
  String get dealerFees => 'दर्ता र डेलिभरी शुल्क';

  @override
  String get purchaseMiscTotal => 'कुल शुल्क';

  @override
  String get purchaseGrandTotal => 'गाडी मूल्य + शुल्क';

  @override
  String get optionalInsurance => 'वैकल्पिक बीमा (मासिक)';

  @override
  String get optionalInsuranceAnnual => 'वैकल्पिक बीमा';

  @override
  String get monthlyKm => 'मासिक दूरी';

  @override
  String get fuelEfficiency => 'इन्धन दक्षता';

  @override
  String get gasolinePrice => 'पेट्रोल मूल्य';

  @override
  String get inspectionFee => 'निरीक्षण (वार्षिक)';

  @override
  String get gasolineCost => 'पेट्रोल खर्च';

  @override
  String get annualTotal => 'वार्षिक मर्मत कुल';

  @override
  String get monthlyBreakdown => 'मासिक अनुमान';

  @override
  String get parkingNote =>
      '※पार्किङ शुल्क क्षेत्र अनुसार फरक हुन्छ, समावेश छैन।';

  @override
  String get yourCountry => 'तपाईंको देश';

  @override
  String get licenseSteps => 'रूपान्तरण चरण';

  @override
  String get licenseFee => 'अनुमानित शुल्क';

  @override
  String get licenseExamLang => 'परीक्षा भाषाहरू';

  @override
  String get licenseTips => 'सुझाव';

  @override
  String get licenseDifficultyEasy => 'साटासाट मात्र';

  @override
  String get licenseDifficultyMedium => 'आंशिक परीक्षा मुक्त';

  @override
  String get licenseDifficultyHard => 'परीक्षा आवश्यक';

  @override
  String get licenseDisclaimer =>
      'लाइसense रूपान्तरण नियम प्रान्त र समय अनुसार फरक हुन्छ। नजिकको लाइसense केन्द्रमा पुष्टि गर्नुहोस्।';

  @override
  String get carSimTaxDisclaimer =>
      'Eco-car कर छुट बिना गणना। वास्तविक लागत कम हुन सक्छ।';

  @override
  String get carSimInsuranceDisclaimer =>
      'बीमा उमेर, ग्रेड र गाडी अनुसार फरक हुन्छ। अनुमान मात्र।';

  @override
  String get countryMM => 'म्यानमार';

  @override
  String get countryVN => 'भियतनाम';

  @override
  String get countryNP => 'नेपाल';

  @override
  String get countryPH => 'फिलिपिन्स';

  @override
  String get countryID => 'इन्डोनेसिया';

  @override
  String get countryTH => 'थाइल्याण्ड';

  @override
  String get countryCN => 'चीन';

  @override
  String get countryKR => 'दक्षिण कोरिया';

  @override
  String get countryUS => 'USA';

  @override
  String get countryOther => 'अन्य';
}
