class UsersController < ApplicationController
    def signup
        identifier = params[:email] || params[:phone]

        return render json: { error: "Email or phone is required" }, status: :unprocessable_entity if identifier.blank?

        user = User.find_by(email: params[:email]) || User.find_by(phone: params[:phone])
        return render json: { error: "User already exists" }, status: :conflict if user

        # Generate OTP simulation
        otp = rand(1000..9999).to_s

        user = User.new(
        email: params[:email],
        phone: params[:phone],
        referral_code: params[:referral_code],
        otp: otp
        )

        if user.save
        render json: {
            message: "Signup successful. Use /verify to confirm OTP.",
            otp: otp,   
            user_id: user.id
        }, status: :created
        else
        render json: { error: user.errors.full_messages }, status: :unprocessable_entity
        end
    end

      def verify
        identifier = params[:email] || params[:phone]

        user = User.find_by(email: params[:email]) || User.find_by(phone: params[:phone])
        return render json: { error: "User not found" }, status: :not_found unless user

        if user.otp == params[:otp]
        user.update(verified: true)
        render json: { message: "Account verified successfully" }, status: :ok
        else
        render json: { error: "Invalid OTP" }, status: :unprocessable_entity
        end
    end

end
