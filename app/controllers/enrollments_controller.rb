# app/controllers/enrollments_controller.rb

class EnrollmentsController < ApplicationController
  # --- FILTROS ---
  # Asegura que solo los usuarios autenticados puedan crear una inscripción.
  before_action :authenticate_user!

  # --- ACCIONES ---
  def create
    # 1. Encontrar el programa al que el usuario se quiere inscribir.
    @program = Program.find(params[:program_id])

    # 2. Crear una nueva inscripción asociada al usuario actual (current_user) y al programa.
    @enrollment = @program.enrollments.build(user: current_user)

    # 3. Intentar guardar la inscripción en la base de datos.
    if @enrollment.save
      # Si se guarda con éxito:
      # a. Enviar el correo de confirmación de forma asíncrona.
      EnrollmentMailer.with(enrollment: @enrollment).confirmation_email.deliver_later

      # b. Redirigir de vuelta a la página del programa con un mensaje de éxito.
      redirect_to @program, notice: "¡Inscripción exitosa! Hemos enviado un correo de confirmación."
    else
      # Si falla (por ejemplo, si el usuario ya estaba inscrito),
      # redirigir con el mensaje de error que definimos en el modelo.
      redirect_to @program, alert: @enrollment.errors.full_messages.to_sentence
    end
  end
end
