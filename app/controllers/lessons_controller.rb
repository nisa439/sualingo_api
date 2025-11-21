class LessonsController < ApplicationController
  def create
    lesson = Lesson.new(lesson_params)
    if lesson.save
      render json: lesson, status: :created
    else
      render json: { errors: lesson.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def lesson_params
    params.require(:lesson).permit(:subject, :video_url, :report, :analysis, :course_id)
  end
end

