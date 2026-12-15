class PlaylistsController < ApplicationController
  before_action :require_user
  before_action :set_playlist, only: :show

  def index
    @playlists = current_user.playlists.includes(:titles).order(:name)
    @playlist = current_user.playlists.new
  end

  def show
    @playlist_items = @playlist.playlist_items.includes(:title).order(:created_at)
    @available_titles = Title.where(kind: Playlist::CONTENT_KINDS).where.not(id: @playlist.title_ids).order(:name)
  end

  def create
    @playlist = current_user.playlists.new(playlist_params)

    if @playlist.save
      redirect_to playlists_path, notice: "Подборка «#{@playlist.name}» создана."
    else
      @playlists = current_user.playlists.includes(:titles).order(:name)
      render :index, status: :unprocessable_content
    end
  end

  private

  def require_user
    return if current_user

    redirect_to login_path, alert: "Войдите, чтобы пользоваться подборками."
  end

  def set_playlist
    @playlist = current_user.playlists.find(params[:id])
  end

  def playlist_params
    params.require(:playlist).permit(:name)
  end
end
