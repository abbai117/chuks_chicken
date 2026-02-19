class CartsController < ApplicationController

before_action :set_user
  before_action :set_cart

  def add_item
    food = Food.find_by(id: params[:food_id])

    return render json: { error: "Food not found" }, status: :not_found unless food
    return render json: { error: "Food unavailable" }, status: :unprocessable_entity unless food.available

    cart_item = @cart.cart_items.find_by(food_id: food.id)

    if cart_item
      cart_item.update(quantity: cart_item.quantity + 1)
    else
      @cart.cart_items.create(food: food, quantity: 1)
    end

    render json: { message: "Item added to cart successfully" }, status: :ok
  end

    def show
        render json: {
        cart_id: @cart.id,
        items: @cart.cart_items.includes(:food).map do |item|
            {
            food_id: item.food.id,
            name: item.food.name,
            quantity: item.quantity,
            price: item.food.price,
            total: item.food.price * item.quantity
            }
        end
        }, status: :ok
    end

    def clear
        @cart.cart_items.destroy_all
        render json: { message: "Cart cleared" }, status: :ok
    end

      private

  def set_user
    @user = User.find(params[:user_id])
  end

  def set_cart
    @cart = @user.cart || @user.create_cart
  end



end
