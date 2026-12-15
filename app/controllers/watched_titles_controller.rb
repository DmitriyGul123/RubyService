class WatchedTitlesController < ApplicationController
  before_action :require_user
  before_action :set_title

  def create
    current_user.watched_title_records.find_or_create_by!(title: @title)
    redirect_back fallback_location: title_path(@title), notice: "«#{@title.name}» отмечен как просмотренный."
  end

  def destroy
    current_user.watched_title_records.find_by!(title: @title).destroy!
    redirect_back fallback_location: title_path(@title), notice: "«#{@title.name}» снова участвует в выборе."
  end

  private

  def require_user
    return if current_user

    redirect_to login_path, alert: "Войдите, чтобы отмечать просмотренное."
  end

  def set_title
    @title = Title.where(kind: WatchedTitle::CONTENT_KINDS).find(params[:title_id])
  end
end
