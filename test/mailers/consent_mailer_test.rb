require "test_helper"

class ConsentMailerTest < ActionMailer::TestCase
  test "granted confirms the consent to the citizen" do
    consent = consents(:one)
    email = ConsentMailer.granted(consent)

    assert_equal [ "alice@example.com" ], email.to
    assert_equal "Your consent for Health Card Renewal has been granted", email.subject
    assert_match "Alice Tremblay", email.body.encoded
    assert_match "has been granted", email.body.encoded
  end

  test "revoked confirms the withdrawal to the citizen" do
    consent = consents(:revoked)
    email = ConsentMailer.revoked(consent)

    assert_equal [ "bob@example.com" ], email.to
    assert_equal "Your consent for Driver's Licence has been revoked", email.subject
    assert_match "Bob Singh", email.body.encoded
    assert_match "has been revoked", email.body.encoded
  end

  test "expired tells the citizen which service expired" do
    consent = consents(:old)
    email = ConsentMailer.expired(consent)

    assert_equal [ "bob@example.com" ], email.to
    assert_equal "Your consent for Health Card Renewal has expired", email.subject
    assert_match "Bob Singh", email.body.encoded
    assert_match "Health Card Renewal", email.body.encoded
  end
end
