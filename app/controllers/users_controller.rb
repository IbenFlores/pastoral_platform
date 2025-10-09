class UsersController < ApplicationController
  # app/controllers/users_controller.rb
  def show
    @user = User.find(params[:id])
    @enrollments = @user.enrollments.includes(:program)
    @testimonials = @user.testimonials
  end
end
