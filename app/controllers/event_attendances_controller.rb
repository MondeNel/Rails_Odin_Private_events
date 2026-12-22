class EventAttendancesController < ApplicationController
  before_action :authenticate_user!

  def create
    @event = Event.find(params[:event_id])
    @attendance = current_user.event_attendances.build(attended_event: @event)

    if @attendance.save
      redirect_to @event, notice: "You are now attending this event!"
    else
      redirect_to @event, alert: "Unable to attend event."
    end
  end

  def destroy
    @attendance = current_user.event_attendances.find(params[:id])
    event = @attendance.attended_event
    @attendance.destroy
    redirect_to event, notice: "You are no longer attending this event."
  end
end
