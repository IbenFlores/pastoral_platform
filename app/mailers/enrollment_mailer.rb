class EnrollmentMailer < ApplicationMailer
  default from: "notifications@example.com"

  def confirmation_email
    @enrollment = params[:enrollment]
    @user = @enrollment.user
    @program = @enrollment.program
    mail(to: @user.email, subject: "Confirmación de Inscripción: #{@program.title}")
  end
end
