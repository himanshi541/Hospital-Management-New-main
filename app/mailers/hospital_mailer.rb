class HospitalMailer < ApplicationMailer
  def hospital_updated(hospital)
    @hospital = hospital
    @previous_address = hospital.previous_changes["address"]&.first
    @new_address = hospital.previous_changes["address"]&.last
    mail(to: @hospital.admin_email, subject: "Hospital Details Updated")
  end
end
