class UsersController < ApplicationController

  def create
    user = User.new(user_params)
    if user.save
      render json: user, status: :created
    else
      render json: { error: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    user = User.find(params[:id])
    render json: user
  end

  # ⭐ Kullanıcıya rozet ekleme (asıl eksik olan kısım)
  def add_badge
    user = User.find(params[:user_id])
    badge = Badge.find(params[:badge_id])

    user.badges << badge unless user.badges.include?(badge)

    render json: {
      message: "Badge assigned successfully",
      user: user,
      badges: user.badges
    }, status: :ok
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end



