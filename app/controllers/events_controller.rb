class EventsController < ApplicationController
  before_action :set_event, only: %i[ show edit update destroy ]

  # GET /events or /events.json
  def index
    @events = Event.all

    # Esta es la parte crucial.
    respond_to do |format|
      format.html # Esto renderiza la vista index.html.erb normal
      # Esto responde a la petición de JavaScript, enviando los datos en formato JSON
      format.json {
        render json: @events.map do |event|
          {
            title: event.title,
            start: event.start_time,
            end: event.end_time,
            url: event_url(event) # URL para que se pueda hacer clic en el evento
          }
        end
      }
    end
  end

  # GET /events/1 or /events/1.json
  def show
    @event = Event.find(params[:id])
    respond_to do |format|
      format.html
      format.ics do
        cal = Icalendar::Calendar.new
        cal.event do |e|
          e.dtstart     = Icalendar::Values::DateTime.new(@event.start_time)
          e.dtend       = Icalendar::Values::DateTime.new(@event.end_time)
          e.summary     = @event.title
          e.description = @event.description
          e.location    = @event.location
        end
        render plain: cal.to_ical, content_type: "text/calendar"
      end
    end
  end

  # GET /events/new
  def new
    @event = Event.new
  end

  # GET /events/1/edit
  def edit
  end

  # POST /events or /events.json
  def create
    @event = Event.new(event_params)

    respond_to do |format|
      if @event.save
        format.html { redirect_to @event, notice: "Event was successfully created." }
        format.json { render :show, status: :created, location: @event }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /events/1 or /events/1.json
  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to @event, notice: "Event was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /events/1 or /events/1.json
  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to events_path, notice: "Event was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = Event.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def event_params
      params.expect(event: [ :title, :description, :start_time, :end_time, :location, :category ])
    end
end
