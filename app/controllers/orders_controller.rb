class OrdersController < ApplicationController
  before_action :set_user

  def create
    cart = @user.cart
    return render json: { error: "Cart is empty" }, status: :unprocessable_entity if cart.cart_items.empty?

    # Validate availability
    cart.cart_items.each do |item|
      unless item.food.available
        return render json: { error: "#{item.food.name} is no longer available" },
                      status: :unprocessable_entity
      end
    end

    # Calculate total
    total = cart.cart_items.sum { |item| item.quantity * item.food.price }

    # Create order
    order = @user.orders.create(total_amount: total, status: "pending")

    # Create order items
    cart.cart_items.each do |item|
      order.order_items.create(
        food_id: item.food.id,
        quantity: item.quantity,
        price_snapshot: item.food.price
      )
    end

    # Clear cart
    cart.cart_items.destroy_all

    render json: {
      message: "Order created successfully",
      order_id: order.id,
      total_amount: total,
      status: order.status
    }, status: :created
  end

    def show
        order = @user.orders.find_by(id: params[:id])
        return render json: { error: "Order not found" }, status: :not_found unless order

        render json: {
        order_id: order.id,
        status: order.status,
        total_amount: order.total_amount,
        items: order.order_items.map do |item|
            {
            food_name: item.food.name,
            qty: item.quantity,
            price: item.price_snapshot,
            total: item.price_snapshot * item.quantity
            }
        end
        }, status: :ok
    end

  private

  def set_user
    @user = User.find(params[:user_id])
  end



end
