class HospitalsController < ApplicationController
  before_action :set_hospital, only: %i[show edit destroy update]
  def index
    @hospitals = Hospital.order(:id).page(params[:page]).per(20)
  end

  def new
    @hospital = Hospital.new
  end

  def show
  end

  def edit
  end

  def create
    @hospital = Hospital.new(params_hospital)
    if @hospital.save
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @hospital.update(params_hospital)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
     @hospital.destroy
      respond_to do |format|
        format.turbo_stream
      end
    end

  private

  def params_hospital
    params.require(:hospital).permit(:name, :admin_email, :address)
  end

  def set_hospital
    @hospital = Hospital.find(params[:id])
  end
end
