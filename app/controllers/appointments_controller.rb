class AppointmentsController < ApplicationController
  before_action :set_appointment, only: [:show, :update, :destroy]

  # GET /appointments
  def index
    appointments = Appointment.includes(:patient, :doctor).all
    render json: appointments.as_json(include: [:patient, :doctor])
  end

  # GET /appointments/:id
  def show
    render json: @appointment.as_json(include: [:patient, :doctor])
  end

  # POST /appointments
  def create
    appointment = Appointment.new(appointment_params)

    unless appointment.doctor
      return render json: { error: "Doctor not found" }, status: :unprocessable_entity
    end

    # Basit kural: aynı doktor, aynı tarihte ikinci randevu alamaz
    if Appointment.exists?(doctor_id: appointment.doctor_id, date: appointment.date)
      return render json: { error: "Doctor is not available at this time" }, status: :unprocessable_entity
    end

    appointment.status ||= "scheduled"

    if appointment.save
      render json: appointment.as_json(include: [:patient, :doctor]), status: :created
    else
      render json: { errors: appointment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT/PATCH /appointments/:id
  def update
    if @appointment.update(appointment_params)
      render json: @appointment.as_json(include: [:patient, :doctor])
    else
      render json: { errors: @appointment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /appointments/:id
  def destroy
    @appointment.destroy
    head :no_content
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Appointment not found" }, status: :not_found
  end

  def appointment_params
    params.require(:appointment).permit(:patient_id, :doctor_id, :date, :status)
  end
end
