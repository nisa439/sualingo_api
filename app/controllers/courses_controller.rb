class CoursesController < ApplicationController

  # GET /courses
  def index
    courses = Course.all
    render json: courses
  end

  # GET /courses/:id
  def show
    course = Course.find(params[:id])
    render json: course
  end

  # POST /courses
  def create
    course = Course.new(course_params)
    if course.save
      render json: course, status: :created
    else
      render json: { errors: course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def course_params
    params.require(:course).permit(:title, :description, :level, :language)
  end

end

