class FoodsController < ApplicationController
    def index
    foods = Food.where(available: true)
    render json: foods, status: :ok
  end

    def create
    food = Food.new(food_params)

    if food.save
      render json: { message: "Food item created successfully", food: food }, status: :created
    else
      render json: { errors: food.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def food_params
    params.require(:food).permit(:name, :description, :price, :available)
  end
end


