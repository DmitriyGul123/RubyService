class RandomTitlesController < ApplicationController
  before_action :require_user

  CONTENT_KINDS = ["Все", *WatchedTitle::CONTENT_KINDS].freeze

  def show
    @kind = params[:kind].presence || "Фильм"
    return head :not_found unless CONTENT_KINDS.include?(@kind)

    @titles = Title.where.not(id: current_user.watched_title_records.select(:title_id))
    @titles = @titles.where(kind: @kind) unless @kind == "Все"
    @title = @titles.order(Arel.sql("RANDOM()")).first
  end

  private

  def require_user
    return if current_user

    redirect_to login_path, alert: "Войдите, чтобы выбрать фильм на вечер."
  end
end
