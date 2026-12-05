# Preview all emails at http://localhost:3000/rails/mailers/consent_mailer
class ConsentMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/consent_mailer/granted
  def granted
    ConsentMailer.granted(Consent.includes(:citizen, :service).active.take)
  end

  # Preview this email at http://localhost:3000/rails/mailers/consent_mailer/revoked
  def revoked
    ConsentMailer.revoked(Consent.includes(:citizen, :service).where.not(revoked_at: nil).take)
  end

  # Preview this email at http://localhost:3000/rails/mailers/consent_mailer/expired
  def expired
    ConsentMailer.expired(Consent.includes(:citizen, :service).take)
  end
end
