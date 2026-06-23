/// ユーザーが登録する在留期限情報のモデル
class UserVisaModel {
  final String visaTypeId;
  final DateTime expirationDate;
  final bool notifyOneMonthBefore;
  final bool notifyTwoWeeksBefore;
  final bool notifyThreeDaysBefore;

  const UserVisaModel({
    required this.visaTypeId,
    required this.expirationDate,
    required this.notifyOneMonthBefore,
    required this.notifyTwoWeeksBefore,
    required this.notifyThreeDaysBefore,
  });

  factory UserVisaModel.fromJson(Map<String, dynamic> json) {
    return UserVisaModel(
      visaTypeId: json['visa_type_id'] as String,
      expirationDate: DateTime.parse(json['expiration_date'] as String),
      notifyOneMonthBefore: json['notify_one_month_before'] as bool,
      notifyTwoWeeksBefore: json['notify_two_weeks_before'] as bool,
      notifyThreeDaysBefore: json['notify_three_days_before'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
        'visa_type_id': visaTypeId,
        'expiration_date': expirationDate.toIso8601String().split('T').first,
        'notify_one_month_before': notifyOneMonthBefore,
        'notify_two_weeks_before': notifyTwoWeeksBefore,
        'notify_three_days_before': notifyThreeDaysBefore,
      };
}
