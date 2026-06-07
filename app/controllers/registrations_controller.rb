class RegistrationsController < ApplicationController
  allow_unauthenticated_access only: %i[new create]

  def new
    @user = User.new
  end

  def create
    @user = User.new(registration_params)

    if @user.save
      start_new_session_for(@user)

      flash[:notice] = "Registration successful. Welcome!"

      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.action(:redirect, root_path)
        end

        format.html do
          redirect_to root_path, status: :see_other
        end
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def registration_params
    params.require(:user).permit(
      :first_name,
      :last_name,
      :country,
      :country_code,
      :phone,
      :email_address,
      :password,
      :terms_accepted
    )
  end
end
