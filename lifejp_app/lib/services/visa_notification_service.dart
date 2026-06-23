import '../models/user_visa_model.dart';

/// 在留期限リマインドの通知予定日
class VisaNotificationSchedule {
  final DateTime notifyDate;
  final String labelKey; // 'oneMonth' / 'twoWeeks' / 'threeDays'

  const VisaNotificationSchedule({
    required this.notifyDate,
    required this.labelKey,
  });
}

/// 在留期限リマインドのプッシュ通知ロジック
class VisaNotificationService {
  /// UserVisaModel から通知予定日時を計算する
  static List<VisaNotificationSchedule> calculateNotificationDates(
    UserVisaModel userVisa,
  ) {
    final schedules = <VisaNotificationSchedule>[];
    final expiration = DateTime(
      userVisa.expirationDate.year,
      userVisa.expirationDate.month,
      userVisa.expirationDate.day,
    );

    if (userVisa.notifyOneMonthBefore) {
      schedules.add(VisaNotificationSchedule(
        notifyDate: expiration.subtract(const Duration(days: 30)),
        labelKey: 'oneMonth',
      ));
    }
    if (userVisa.notifyTwoWeeksBefore) {
      schedules.add(VisaNotificationSchedule(
        notifyDate: expiration.subtract(const Duration(days: 14)),
        labelKey: 'twoWeeks',
      ));
    }
    if (userVisa.notifyThreeDaysBefore) {
      schedules.add(VisaNotificationSchedule(
        notifyDate: expiration.subtract(const Duration(days: 3)),
        labelKey: 'threeDays',
      ));
    }

    schedules.sort((a, b) => a.notifyDate.compareTo(b.notifyDate));
    return schedules;
  }

  /// 通知スケジュールを Supabase に保存する（仮実装）
  static Future<void> saveNotificationSchedule(
    UserVisaModel userVisa,
    List<VisaNotificationSchedule> schedules,
  ) async {
    // TODO: Supabase の notification_schedules テーブルに保存する
    //
    // final supabase = Supabase.instance.client;
    // for (final schedule in schedules) {
    //   await supabase.from('notification_schedules').upsert({
    //     'visa_type_id': userVisa.visaTypeId,
    //     'expiration_date': userVisa.expirationDate.toIso8601String(),
    //     'notify_date': schedule.notifyDate.toIso8601String(),
    //     'label_key': schedule.labelKey,
    //   });
    // }

    await Future.delayed(const Duration(milliseconds: 300));
  }
}
