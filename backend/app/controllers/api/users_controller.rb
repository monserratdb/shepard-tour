module Api
  class UsersController < ApplicationController
    def show
      user = User.first_or_create!(name: 'Demo User', email: 'demo@example.com')
      render json: user
    end

    def update
      user = User.first
      if user.update(user_params)
        render json: user
      else
        render json: user.errors, status: :unprocessable_entity
      end
    end

    private

    def user_params
      params.permit(:name, :email)
    end
  end
end
