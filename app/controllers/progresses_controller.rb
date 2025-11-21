class ProgressesController < ApplicationController
  def create
    progress = Progress.new(progress_params)
    if progress.save
      render json: progress, status: :created
    else
      render json: { errors: progress.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    progress = Progress.find(params[:id])
    if progress.update(progress_params)
      render json: progress, status: :ok
    else
      render json: { errors: progress.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def progress_params
    params.require(:progress).permit(:user_id, :lesson_id, :status, :score)
  end
end

