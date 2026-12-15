class PlaylistItemsController < ApplicationController
  before_action :require_user
  before_action :set_playlist

  def create
    title = Title.where(kind: Playlist::CONTENT_KINDS).find(params[:title_id])
    item = @playlist.playlist_items.find_or_initialize_by(title: title)

    if item.save
      message = item.previously_new_record? ? "«#{title.name}» добавлен в подборку." : "Эта запись уже есть в подборке."
      redirect_to playlist_path(@playlist), notice: message
    else
      redirect_to playlist_path(@playlist), alert: item.errors.full_messages.to_sentence
    end
  end

  def destroy
    item = @playlist.playlist_items.find(params[:id])
    item.destroy!

    redirect_to playlist_path(@playlist), notice: "Запись удалена из подборки."
  end

  private

  def require_user
    return if current_user

    redirect_to login_path, alert: "Войдите, чтобы пользоваться подборками."
  end

  def set_playlist
    @playlist = current_user.playlists.find(params[:playlist_id])
  end
end
