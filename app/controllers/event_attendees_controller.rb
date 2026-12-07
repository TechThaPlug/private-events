
class EventAttendeesController < ApplicationController
  before_action :authenticate_user!

  def create
    @event = Event.find(params[:event_id])

    if params[:email].present?
      register_user
    else
      register_current_user
    end
  end

  private

  def register_user
    unless @event.creator == current_user
      redirect_to @event, alert: "Only the event creator can register users."
      return
    end

    user = User.find_by(email: params[:email].strip.downcase)

    unless user
      redirect_to @event, alert: "No user found with that email address."
      return
    end

    if user == @event.creator
      redirect_to @event, alert: "The creator is already associated with this event."
      return
    end

    attendance = user.event_attendances.build(attended_event: @event)

    if attendance.save
      redirect_to @event, notice: "#{user.email} has been registered!"
    else
      redirect_to @event, alert: "This user is already registered."
    end
  end

  def register_current_user
    if @event.creator == current_user
      redirect_to @event, alert: "You created this event."
      return
    end

    attendance = current_user.event_attendances.build(
      attended_event: @event
    )

    if attendance.save
      redirect_to @event, notice: "You are now attending this event!"
    else
      redirect_to @event, alert: "You are already attending this event."
    end
  end
end
