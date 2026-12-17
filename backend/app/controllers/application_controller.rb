class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound do
    render json: { errors: ["Registro não encontrado."] }, status: :not_found
  end

  rescue_from ActionController::ParameterMissing do
    render json: { errors: ["Parâmetros obrigatórios ausentes."] }, status: :bad_request
  end

  rescue_from ActiveRecord::RecordInvalid, ActiveRecord::RecordNotDestroyed do |error|
    render json: { errors: error.record.errors.full_messages }, status: :unprocessable_entity
  end
end
