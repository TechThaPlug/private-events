class EventsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]
  before_action :set_event, only: [ :show ]
  before_action :ensure_event_access!, only: [ :show ]

  def index
    if user_signed_in?
      @events = Event.includes(:creator).where(
        "events.private = :public OR events.creator_id = :user_id OR events.id IN (SELECT attended_event_id FROM event_attendees WHERE attendee_id = :user_id)",
        public: false,
        user_id: current_user.id
      ).order(date: :asc)
    else
      @events = Event.includes(:creator).where(private: false).order(date: :asc)
    end
  end

  def show
  end

  def new
    @event = current_user.created_events.build
  end

  def create
    @event = current_user.created_events.build(event_params)

    if @event.save
      redirect_to @event, notice: "Event created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def ensure_event_access!
    return unless @event.private?

    allowed = user_signed_in? &&
              (@event.creator_id == current_user.id ||
               @event.attendees.exists?(id: current_user.id))

    unless allowed
      redirect_to events_path, alert: "You are not authorized to view this private event."
    end
  end

  def event_params
    params.require(:event).permit(:name, :description, :date, :location, :private)
  end
end
