class ScreenTimeTrackersController < ApplicationController
  before_action :set_screen_time_tracker, only: %i[ show edit update destroy ]

  # GET /screen_time_trackers or /screen_time_trackers.json
  def index
    @screen_time_trackers =  ScreenTimeTracker.all

    # Daily Date 
    today = Date.today
    @total_duration = ScreenTimeTracker.where(date: today).sum(:duration)
    @today = today


    # categories
    @categories = ScreenTimeTracker.where.not(category: nil).distinct.pluck(:category)
    # Filtering Functionality
     if params[:category].present?
      @screen_time_trackers = @screen_time_trackers.where(category:params[:category])
    end

    if params[:app_name].present?
      @screen_time_trackers = @screen_time_trackers.where(app_name: params[:app_name])
    end

    if params[:date].present?
      @screen_time_trackers = @screen_time_trackers.where(date: params[:date])
    end 

    # Sorting Functionality
    if params[:sorting_by] == 'duration'
      @screen_time_trackers = @screen_time_trackers.order(duration: :desc)
    elsif params[:sorting_by] == 'date'
      @screen_time_trackers = @screen_time_trackers.order(date: :desc)
    end
  end

  # GET /screen_time_trackers/1 or /screen_time_trackers/1.json
  def show
    @screen_time_trackers = ScreenTimeTracker.find(params[:id])
  end

  # GET /screen_time_trackers/new
  def new
    @screen_time_tracker = ScreenTimeTracker.new
  end

  # GET /screen_time_trackers/1/edit
  def edit
    @screen_time_trackers = ScreenTimeTracker.find(params[:id])
  end

  # POST /screen_time_trackers or /screen_time_trackers.json
  def create
    @screen_time_tracker = ScreenTimeTracker.new(screen_time_tracker_params)


    respond_to do |format|
      if @screen_time_tracker.save
        format.html { redirect_to @screen_time_tracker, notice: "Screen time tracker was successfully created." }
        format.json { render :show, status: :created, location: @screen_time_tracker }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @screen_time_tracker.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /screen_time_trackers/1 or /screen_time_trackers/1.json
  def update
    respond_to do |format|
      if @screen_time_tracker.update(screen_time_tracker_params)
        format.html { redirect_to @screen_time_tracker, notice: "Screen time tracker was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @screen_time_tracker }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @screen_time_tracker.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /screen_time_trackers/1 or /screen_time_trackers/1.json
  def destroy
    @screen_time_tracker.destroy!

    respond_to do |format|
      format.html { redirect_to screen_time_trackers_path, notice: "Screen time tracker was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_screen_time_tracker
      @screen_time_tracker = ScreenTimeTracker.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def screen_time_tracker_params
      params.require(:screen_time_tracker).permit(:app_name, :duration, :category, :date)
    end
end
