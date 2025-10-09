class HelpCentersController < ApplicationController
  before_action :set_help_center, only: %i[ show edit update destroy ]

  # GET /help_centers or /help_centers.json
  def index
    @help_centers = HelpCenter.all
  end

  # GET /help_centers/1 or /help_centers/1.json
  def show
  end

  # GET /help_centers/new
  def new
    @help_center = HelpCenter.new
  end

  # GET /help_centers/1/edit
  def edit
  end

  # POST /help_centers or /help_centers.json
  def create
    @help_center = HelpCenter.new(help_center_params)

    respond_to do |format|
      if @help_center.save
        format.html { redirect_to @help_center, notice: "Help center was successfully created." }
        format.json { render :show, status: :created, location: @help_center }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @help_center.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /help_centers/1 or /help_centers/1.json
  def update
    respond_to do |format|
      if @help_center.update(help_center_params)
        format.html { redirect_to @help_center, notice: "Help center was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @help_center }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @help_center.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /help_centers/1 or /help_centers/1.json
  def destroy
    @help_center.destroy!

    respond_to do |format|
      format.html { redirect_to help_centers_path, notice: "Help center was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_help_center
      @help_center = HelpCenter.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def help_center_params
      params.expect(help_center: [ :name, :address, :latitude, :longitude, :phone, :description, :needs ])
    end
end
