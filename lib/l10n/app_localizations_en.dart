// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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
  String get deductionTotal => 'Total deductions';

  @override
  String deductionTotalConverted(String amount, String symbol) {
    return 'Approx. $amount $symbol';
  }

  @override
  String get houseSim => 'Buy a Home';

  @override
  String get houseSimSub => 'Initial costs & loan calculator';

  @override
  String get initialCost => 'Initial Costs';

  @override
  String get loanCalc => 'Loan Calculator';

  @override
  String get annualTax => 'Annual Tax';

  @override
  String get propertyPrice => 'Property Price';

  @override
  String get propertyType => 'Property Type';

  @override
  String get newMansion => 'New Condo';

  @override
  String get usedMansion => 'Used Condo';

  @override
  String get newHouse => 'New House';

  @override
  String get usedHouse => 'Used House';

  @override
  String get brokerageFee => 'Brokerage Fee';

  @override
  String get registrationTax => 'Registration Tax';

  @override
  String get stampTax => 'Stamp Tax';

  @override
  String get fireInsurance => 'Fire Insurance (10 years)';

  @override
  String get otherCosts => 'Other Costs';

  @override
  String get miscTotal => 'Total Misc. Costs';

  @override
  String get grandTotal => 'Property Price + Costs';

  @override
  String get loanAmount => 'Loan Amount';

  @override
  String get annualRate => 'Interest Rate (annual)';

  @override
  String get loanYears => 'Loan Term';

  @override
  String get monthlyPayment => 'Monthly Payment';

  @override
  String get totalPayment => 'Total Payment';

  @override
  String get totalInterest => 'Total Interest';

  @override
  String get loanEligibility => 'Foreigner Loan Eligibility Check';

  @override
  String get fixedAssetTax => 'Fixed Asset Tax';

  @override
  String get cityPlanningTax => 'City Planning Tax';

  @override
  String get annualTaxTotal => 'Annual Tax Total';

  @override
  String get perMonth => 'Per Month';

  @override
  String get variableRate => 'Variable Rate';

  @override
  String get fixedRate => 'Fixed Rate';

  @override
  String get permanentResidency => 'Permanent Residency';

  @override
  String get yearsEmployed => 'Years Employed';

  @override
  String get residenceStatusLabel => 'Residence Status';

  @override
  String get yearUnit => ' years';

  @override
  String get approxLabel => 'Approx.';

  @override
  String get loanEligibilityPermanentGood => 'Advantageous for loan screening';

  @override
  String get loanEligibilityPermanentCaution =>
      'Possible without PR, but fewer banks';

  @override
  String get loanEligibilityEmployedGood => '3+ years: eligible at many banks';

  @override
  String get loanEligibilityEmployedCaution =>
      'Under 3 years: screening may be strict';

  @override
  String get loanEligibilityStatusGood =>
      'Favorable residence status for loans';

  @override
  String get loanEligibilityStatusCaution =>
      'Residence period may affect screening';

  @override
  String get loanEligibilityAgeGood => 'Within typical age range';

  @override
  String get loanEligibilityAgeCaution => 'Age may affect loan conditions';

  @override
  String get loanEligibilityDisclaimer =>
      'This check is for reference only. Does not guarantee approval.';

  @override
  String get houseSimCostDisclaimer =>
      'Brokerage fees have legal caps. Discounts may be negotiable.';

  @override
  String get houseSimTaxDisclaimer =>
      'Assessment values are set by municipalities. This is an estimate.';

  @override
  String get loanStatusPermanent => 'Permanent Resident';

  @override
  String get loanStatusSpouse => 'Spouse of Japanese National';

  @override
  String get loanStatusLongTerm => 'Long-term Resident';

  @override
  String get loanStatusWork => 'Work Visa';

  @override
  String get loanStatusOther => 'Other';

  @override
  String get carSim => 'Buy a Car';

  @override
  String get carSimSub => 'Purchase & maintenance costs';

  @override
  String get carPurchase => 'Purchase Cost';

  @override
  String get carMaintenance => 'Annual Maintenance';

  @override
  String get licenseGuide => 'License Guide';

  @override
  String get carPrice => 'Vehicle Price';

  @override
  String get displacement => 'Engine Size';

  @override
  String get displacementKei => 'Up to 660cc (Kei)';

  @override
  String get displacementUnder1000 => 'Up to 1,000cc';

  @override
  String get displacementUnder1500 => 'Up to 1,500cc';

  @override
  String get displacementUnder2000 => 'Up to 2,000cc';

  @override
  String get displacementOver2000 => '2,001cc+';

  @override
  String get newOrUsed => 'New / Used';

  @override
  String get newCar => 'New';

  @override
  String get usedCar => 'Used';

  @override
  String get consumptionTax => 'Consumption Tax (10%)';

  @override
  String get automobileTax => 'Automobile Tax (1st year)';

  @override
  String get automobileTaxAnnual => 'Automobile Tax';

  @override
  String get weightTax => 'Weight Tax';

  @override
  String get compulsoryInsurance => 'Compulsory Insurance';

  @override
  String get dealerFees => 'Registration & Delivery Fees';

  @override
  String get purchaseMiscTotal => 'Total Fees';

  @override
  String get purchaseGrandTotal => 'Vehicle Price + Fees';

  @override
  String get optionalInsurance => 'Optional Insurance (monthly)';

  @override
  String get optionalInsuranceAnnual => 'Optional Insurance';

  @override
  String get monthlyKm => 'Monthly Distance';

  @override
  String get fuelEfficiency => 'Fuel Efficiency';

  @override
  String get gasolinePrice => 'Gasoline Price';

  @override
  String get inspectionFee => 'Inspection (annualized)';

  @override
  String get gasolineCost => 'Gasoline';

  @override
  String get annualTotal => 'Annual Maintenance Total';

  @override
  String get monthlyBreakdown => 'Monthly Estimate';

  @override
  String get parkingNote =>
      '※Parking costs vary greatly by area and are not included.';

  @override
  String get yourCountry => 'Your Home Country';

  @override
  String get licenseSteps => 'Conversion Steps';

  @override
  String get licenseFee => 'Estimated Fee';

  @override
  String get licenseExamLang => 'Available Exam Languages';

  @override
  String get licenseTips => 'Tips';

  @override
  String get licenseDifficultyEasy => 'Swap Only';

  @override
  String get licenseDifficultyMedium => 'Partial Exam Waiver';

  @override
  String get licenseDifficultyHard => 'Exams Required';

  @override
  String get licenseDisclaimer =>
      'License conversion rules vary by prefecture and time. Confirm with your local license center.';

  @override
  String get carSimTaxDisclaimer =>
      'Calculated without eco-car tax reductions. Actual costs may be significantly lower.';

  @override
  String get carSimInsuranceDisclaimer =>
      'Insurance varies by age, grade, and vehicle. Displayed amount is an estimate.';

  @override
  String get countryMM => 'Myanmar';

  @override
  String get countryVN => 'Vietnam';

  @override
  String get countryNP => 'Nepal';

  @override
  String get countryPH => 'Philippines';

  @override
  String get countryID => 'Indonesia';

  @override
  String get countryTH => 'Thailand';

  @override
  String get countryCN => 'China';

  @override
  String get countryKR => 'South Korea';

  @override
  String get countryUS => 'USA';

  @override
  String get countryOther => 'Other';
}
