class UsersController < ApplicationController
  before_action :set_user, only: [ :show ]

  def show
    @created_events = @user.created_events.order(date: :asc)
    @upcoming_events = @user.attended_events.upcoming.order(date: :asc)
    @past_events = @user.attended_events.past.order(date: :desc)
  end

  private

  def set_user
    @user = User.find(params[:id])
  end
end
