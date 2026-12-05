class ConsentMailer < ApplicationMailer
  def granted(consent)
    @consent = consent

    mail subject: "Your consent for #{consent.service.name} has been granted", to: consent.citizen.email
  end

  def revoked(consent)
    @consent = consent

    mail subject: "Your consent for #{consent.service.name} has been revoked", to: consent.citizen.email
  end

  def expired(consent)
    @consent = consent

    mail subject: "Your consent for #{consent.service.name} has expired", to: consent.citizen.email
  end
end
