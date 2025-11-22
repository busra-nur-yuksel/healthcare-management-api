class DoctorsController < ApplicationController
  # GET /doctors
  def index
    render json: Doctor.all
  end

  # GET /doctors/available
  # Basit kural: Randevusu olan doktor meşgul, hiç randevusu olmayan doktor müsait.
  def available
    busy_doctor_ids = Appointment.pluck(:doctor_id).uniq
    available_doctors = if busy_doctor_ids.empty?
                          Doctor.all
                        else
                          Doctor.where.not(id: busy_doctor_ids)
                        end

    render json: available_doctors
  end
end
