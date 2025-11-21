class BadgesController < ApplicationController

  # GET /badges
  def index
    badges = Badge.all
    render json: badges
  end

  # GET /badges/:id
  def show
    badge = Badge.find(params[:id])
    render json: badge
  end

  # POST /badges
  def create
    badge = Badge.new(badge_params)
    if badge.save
      render json: badge, status: :created
    else
      render json: { errors: badge.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def badge_params
    params.require(:badge).permit(:name, :description, :icon_url, :requirement)
  end

end

