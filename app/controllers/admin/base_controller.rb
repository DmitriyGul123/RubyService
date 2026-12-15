class Admin::BaseController < ApplicationController
  before_action :require_admin

  private

  def require_admin
    unless current_user
      redirect_to login_path, alert: "Войдите, чтобы открыть админ-панель."
      return
    end

    return if current_user.admin?

    redirect_to root_path, alert: "У вас нет доступа к админ-панели."
  end
end
