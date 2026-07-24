class HospitalMailer < ApplicationMailer
  def hospital_updated(hospital)
    @hospital = hospital
    mail( to: @hospital.admin_email, subject: "Hospital Details Updated" )
  end
end
