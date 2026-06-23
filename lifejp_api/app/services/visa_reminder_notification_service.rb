# frozen_string_literal: true

# 在留期限リマインドのプッシュ通知を送信するバッチ処理サービス
#
# 使用方法（cron等）:
#   VisaReminderNotificationService.new.call
#
class VisaReminderNotificationService
  NOTIFICATION_OFFSETS = {
    one_month: 30,
    two_weeks: 14,
    three_days: 3
  }.freeze

  def call
    NOTIFICATION_OFFSETS.each do |label, days_before|
      send_notifications_for(label, days_before)
    end
  end

  private

  def send_notifications_for(label, days_before)
    target_date = Date.current + days_before.days
    users = find_users_expiring_on(target_date, label)

    users.each do |user_visa|
      send_push_notification(user_visa, days_before)
    end
  end

  # 指定日に在留期限が来るユーザーを抽出する
  def find_users_expiring_on(expiration_date, notification_label)
    # TODO: UserVisa モデルが作成されたら以下に置き換える
    #
    # column = notification_column_for(notification_label)
    # UserVisa.where(expiration_date: expiration_date)
    #         .where(column => true)

    []
  end

  def notification_column_for(label)
    case label
    when :one_month then :notify_one_month_before
    when :two_weeks then :notify_two_weeks_before
    when :three_days then :notify_three_days_before
    end
  end

  def send_push_notification(user_visa, days_before)
    message = "在留期限まであと#{days_before}日です。更新手続きの準備をお忘れなく"

    # TODO: FCM 送信処理を実装する
    #
    # fcm_token = user_visa.user.fcm_token
    # return if fcm_token.blank?
    #
    # FcmClient.new.send(
    #   token: fcm_token,
    #   title: "LifeJP 在留期限リマインド",
    #   body: message
    # )

    Rails.logger.info("[VisaReminder] #{message} (visa_type_id: #{user_visa[:visa_type_id]})")
  end
end
