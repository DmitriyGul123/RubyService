class Admin::TitlesController < Admin::BaseController
  CONTENT_KINDS = %w[Фильм Сериал].freeze

  def index
    @titles = Title.where(kind: CONTENT_KINDS).includes(:genres).order(:kind, :name)
  end

  def new
    @title = Title.new(kind: "Фильм")
  end

  def create
    @title = Title.new(title_params)

    unless CONTENT_KINDS.include?(@title.kind)
      @title.errors.add(:kind, "может быть только фильмом или сериалом")
      render :new, status: :unprocessable_content
      return
    end

    if @title.save
      redirect_to admin_titles_path, notice: "«#{@title.name}» добавлен в каталог."
    else
      render :new, status: :unprocessable_content
    end
  end

  private

  def title_params
    params.require(:title).permit(:name, :kind, :description, :release_year, :rating, :poster_url, genre_ids: [])
  end
end
