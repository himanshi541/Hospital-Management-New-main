class Hospital < ApplicationRecord
  has_many :doctors
  validates :name, :admin_email, presence: true

  after_update_commit :notify_admin

  private
  def notify_admin
    HospitalMailer.hospital_updated(self).deliver_now
  end
end
