class Users::RegistrationsController < Devise::RegistrationsController

  protected

  # パスワードなしで更新を許可する設定
  def update_resource(resource, params)
    # パスワード変更時だけ Devise のデフォルト処理を使う
    if params[:password].present? || params[:password_confirmation].present?
      super
    else
      # パスワードなしで更新を許可
      resource.update_without_password(params.except(:current_password))
    end
  end

  # 更新後のリダイレクト先
  def after_update_path_for(resource)
    user_path(resource)   # My page へ
  end
end
