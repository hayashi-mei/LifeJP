// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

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
  String get deductionTotal => 'Tổng khấu trừ';

  @override
  String deductionTotalConverted(String amount, String symbol) {
    return 'Khoảng $amount $symbol';
  }

  @override
  String get houseSim => 'Mua nhà';

  @override
  String get houseSimSub => 'Chi phí ban đầu & tính vay';

  @override
  String get initialCost => 'Chi phí ban đầu';

  @override
  String get loanCalc => 'Tính vay';

  @override
  String get annualTax => 'Thuế hàng năm';

  @override
  String get propertyPrice => 'Giá nhà';

  @override
  String get propertyType => 'Loại nhà';

  @override
  String get newMansion => 'Chung cư mới';

  @override
  String get usedMansion => 'Chung cư cũ';

  @override
  String get newHouse => 'Nhà mới';

  @override
  String get usedHouse => 'Nhà cũ';

  @override
  String get brokerageFee => 'Phí môi giới';

  @override
  String get registrationTax => 'Thuế đăng ký';

  @override
  String get stampTax => 'Thuế tem';

  @override
  String get fireInsurance => 'Bảo hiểm hỏa hoạn (10 năm)';

  @override
  String get otherCosts => 'Chi phí khác';

  @override
  String get miscTotal => 'Tổng chi phí';

  @override
  String get grandTotal => 'Giá nhà + Chi phí';

  @override
  String get loanAmount => 'Số tiền vay';

  @override
  String get annualRate => 'Lãi suất (năm)';

  @override
  String get loanYears => 'Thời hạn vay';

  @override
  String get monthlyPayment => 'Trả hàng tháng';

  @override
  String get totalPayment => 'Tổng thanh toán';

  @override
  String get totalInterest => 'Tổng lãi';

  @override
  String get loanEligibility => 'Kiểm tra vay cho người nước ngoài';

  @override
  String get fixedAssetTax => 'Thuế tài sản';

  @override
  String get cityPlanningTax => 'Thuế quy hoạch';

  @override
  String get annualTaxTotal => 'Tổng thuế hàng năm';

  @override
  String get perMonth => 'Theo tháng';

  @override
  String get variableRate => 'Lãi suất thả nổi';

  @override
  String get fixedRate => 'Lãi suất cố định';

  @override
  String get permanentResidency => 'Thường trú';

  @override
  String get yearsEmployed => 'Số năm làm việc';

  @override
  String get residenceStatusLabel => 'Tình trạng cư trú';

  @override
  String get yearUnit => ' năm';

  @override
  String get approxLabel => 'Khoảng';

  @override
  String get loanEligibilityPermanentGood => 'Thuận lợi cho thẩm định';

  @override
  String get loanEligibilityPermanentCaution =>
      'Có thể vay không cần thường trú';

  @override
  String get loanEligibilityEmployedGood => '3+ năm: nhiều ngân hàng chấp nhận';

  @override
  String get loanEligibilityEmployedCaution => 'Dưới 3 năm: thẩm định khó hơn';

  @override
  String get loanEligibilityStatusGood => 'Tình trạng cư trú thuận lợi';

  @override
  String get loanEligibilityStatusCaution => 'Thời hạn cư trú có thể ảnh hưởng';

  @override
  String get loanEligibilityAgeGood => 'Trong phạm vi tuổi thông thường';

  @override
  String get loanEligibilityAgeCaution => 'Tuổi có thể ảnh hưởng điều kiện';

  @override
  String get loanEligibilityDisclaimer =>
      'Thông tin tham khảo. Không đảm bảo phê duyệt.';

  @override
  String get houseSimCostDisclaimer => 'Phí môi giới có giới hạn pháp luật.';

  @override
  String get houseSimTaxDisclaimer => 'Giá trị đánh giá là ước tính.';

  @override
  String get loanStatusPermanent => 'Thường trú nhân';

  @override
  String get loanStatusSpouse => 'Vợ/chồng người Nhật';

  @override
  String get loanStatusLongTerm => 'Định cư dài hạn';

  @override
  String get loanStatusWork => 'Visa lao động';

  @override
  String get loanStatusOther => 'Khác';

  @override
  String get carSim => 'Mua xe';

  @override
  String get carSimSub => 'Chi phí mua & bảo dưỡng';

  @override
  String get carPurchase => 'Chi phí mua';

  @override
  String get carMaintenance => 'Bảo dưỡng hàng năm';

  @override
  String get licenseGuide => 'Hướng dẫn bằng lái';

  @override
  String get carPrice => 'Giá xe';

  @override
  String get displacement => 'Dung tích';

  @override
  String get displacementKei => 'Đến 660cc (Kei)';

  @override
  String get displacementUnder1000 => 'Đến 1.000cc';

  @override
  String get displacementUnder1500 => 'Đến 1.500cc';

  @override
  String get displacementUnder2000 => 'Đến 2.000cc';

  @override
  String get displacementOver2000 => '2.001cc+';

  @override
  String get newOrUsed => 'Mới / Cũ';

  @override
  String get newCar => 'Xe mới';

  @override
  String get usedCar => 'Xe cũ';

  @override
  String get consumptionTax => 'Thuế tiêu dùng (10%)';

  @override
  String get automobileTax => 'Thuế ô tô (năm đầu)';

  @override
  String get automobileTaxAnnual => 'Thuế ô tô';

  @override
  String get weightTax => 'Thuế trọng lượng';

  @override
  String get compulsoryInsurance => 'Bảo hiểm bắt buộc';

  @override
  String get dealerFees => 'Phí đăng ký & giao xe';

  @override
  String get purchaseMiscTotal => 'Tổng phí';

  @override
  String get purchaseGrandTotal => 'Giá xe + Phí';

  @override
  String get optionalInsurance => 'Bảo hiểm tự nguyện (tháng)';

  @override
  String get optionalInsuranceAnnual => 'Bảo hiểm tự nguyện';

  @override
  String get monthlyKm => 'Quãng đường tháng';

  @override
  String get fuelEfficiency => 'Tiêu thụ nhiên liệu';

  @override
  String get gasolinePrice => 'Giá xăng';

  @override
  String get inspectionFee => 'Kiểm định (theo năm)';

  @override
  String get gasolineCost => 'Tiền xăng';

  @override
  String get annualTotal => 'Tổng bảo dưỡng hàng năm';

  @override
  String get monthlyBreakdown => 'Ước tính tháng';

  @override
  String get parkingNote => '※Phí đỗ xe khác nhau theo khu vực, chưa bao gồm.';

  @override
  String get yourCountry => 'Quốc gia của bạn';

  @override
  String get licenseSteps => 'Các bước chuyển đổi';

  @override
  String get licenseFee => 'Phí ước tính';

  @override
  String get licenseExamLang => 'Ngôn ngữ thi';

  @override
  String get licenseTips => 'Lưu ý';

  @override
  String get licenseDifficultyEasy => 'Chỉ đổi bằng';

  @override
  String get licenseDifficultyMedium => 'Miễn một phần thi';

  @override
  String get licenseDifficultyHard => 'Cần thi';

  @override
  String get licenseDisclaimer =>
      'Quy trình chuyển đổi bằng lái khác nhau theo tỉnh và thời gian. Hãy xác nhận với trung tâm bằng lái gần nhất.';

  @override
  String get carSimTaxDisclaimer =>
      'Tính không bao gồm giảm thuế xe eco. Chi phí thực tế có thể thấp hơn.';

  @override
  String get carSimInsuranceDisclaimer =>
      'Bảo hiểm thay đổi theo tuổi, hạng và loại xe. Số liệu chỉ mang tính tham khảo.';

  @override
  String get countryMM => 'Myanmar';

  @override
  String get countryVN => 'Việt Nam';

  @override
  String get countryNP => 'Nepal';

  @override
  String get countryPH => 'Philippines';

  @override
  String get countryID => 'Indonesia';

  @override
  String get countryTH => 'Thái Lan';

  @override
  String get countryCN => 'Trung Quốc';

  @override
  String get countryKR => 'Hàn Quốc';

  @override
  String get countryUS => 'Mỹ';

  @override
  String get countryOther => 'Khác';
}
