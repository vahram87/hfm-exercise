class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :first_name,
            presence: true,
            length: { minimum: 4 }

  validates :last_name,
            presence: true,
            length: { minimum: 4 }

  validates :country_code,
            presence: true,
            numericality: { only_integer: true }

  validates :email_address,
            presence: true,
            uniqueness: true,
            format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :terms_accepted, acceptance: true

  validate :password_complexity

  private

  def password_complexity
    return if password.blank?

    unless password.match?(/[A-Z]/)
      errors.add(:password, "must include at least 1 capital letter")
    end

    unless password.match?(/\d/)
      errors.add(:password, "must include at least 1 number")
    end

    unless password.match?(/[^A-Za-z0-9]/)
      errors.add(:password, "must include at least 1 symbol")
    end
  end
end
