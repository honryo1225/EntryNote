class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # Deviseで許可するパラメータ
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :image])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :profile, :image])
  end

  # ⭐ ログイン後の遷移先（index）
  def after_sign_in_path_for(resource)
    tweets_path   # ← /tweets (index)
  end

  # ⭐ ログアウト後の遷移先（roginページ）
  def after_sign_out_path_for(resource_or_scope)
    tweets_rogin_path   # ← あなたが作ったログイン前のトップ
  end
end
