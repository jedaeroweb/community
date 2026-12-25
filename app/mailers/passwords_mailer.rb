class PasswordsMailer < ApplicationMailer
  def reset(user)
    @user = user
    mail subject: t("authentication.reset_mail.subject"), to: user.email
  end
end
