catalog = [
  { name: "Дюна: Часть вторая", kind: "Фильм", description: "Пол Атрейдес объединяется с фременами.", release_year: 2024, rating: 8.5, poster_url: "https://image.tmdb.org/t/p/w780/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg", genres: ["Фантастика", "Приключение"] },
  { name: "Разделение", kind: "Сериал", description: "Работа и личная жизнь разделены буквально.", release_year: 2022, rating: 8.7, poster_url: "https://static.tvmaze.com/uploads/images/medium_portrait/548/1371406.jpg", genres: ["Триллер", "Фантастика"] },
  { name: "Hades", kind: "Игра", description: "Сын Аида снова и снова бросает вызов подземному миру.", release_year: 2020, rating: 9.1, poster_url: "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1145360/library_600x900.jpg", genres: ["Экшен", "Приключение"] },
  { name: "Оппенгеймер", kind: "Фильм", description: "История физика, изменившего ход истории.", release_year: 2023, rating: 8.3, poster_url: "https://image.tmdb.org/t/p/w780/ptpr0kGAckfQkJeJIt8st5dglvd.jpg", genres: ["Драма", "История"] },
  { name: "Интерстеллар", kind: "Фильм", description: "Команда исследователей отправляется искать новый дом для человечества.", release_year: 2014, rating: 8.7, poster_url: "https://image.tmdb.org/t/p/w780/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg", genres: ["Фантастика", "Приключение", "Драма"] },
  { name: "Прибытие", kind: "Фильм", description: "Лингвист пытается понять язык загадочных гостей Земли.", release_year: 2016, rating: 7.9, poster_url: "https://image.tmdb.org/t/p/w780/x2FJsf1ElAgr63Y3PNPtJrcmpoe.jpg", genres: ["Фантастика", "Драма"] },
  { name: "Достать ножи", kind: "Фильм", description: "Частный детектив расследует загадочную смерть главы большой семьи.", release_year: 2019, rating: 7.9, poster_url: "https://image.tmdb.org/t/p/w780/pThyQovXQrw2m0s9x82twj48Jq4.jpg", genres: ["Драма", "Комедия"] },
  { name: "Медведь", kind: "Сериал", description: "Шеф-повар возвращается управлять семейной закусочной.", release_year: 2022, rating: 8.6, poster_url: "https://static.tvmaze.com/uploads/images/medium_portrait/629/1574642.jpg", genres: ["Драма", "Комедия"] },
  { name: "Чернобыль", kind: "Сериал", description: "История людей, которые столкнулись с последствиями аварии на атомной станции.", release_year: 2019, rating: 8.7, poster_url: "https://image.tmdb.org/t/p/w780/hlLXt2tOPT6RRnjiUmoxyG1LTFi.jpg", genres: ["Драма", "История"] },
  { name: "Аркейн", kind: "Сериал", description: "Две сестры оказываются по разные стороны конфликта между городами.", release_year: 2021, rating: 8.8, poster_url: "https://image.tmdb.org/t/p/w780/fqldf2t8ztc9aiwn3k6mlX3tvRT.jpg", genres: ["Приключение", "Драма", "Экшен"] },
  { name: "The Legend of Zelda: Breath of the Wild", kind: "Игра", description: "Большое путешествие по открытому миру Хайрула.", release_year: 2017, rating: 9.7, poster_url: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3p2d.jpg", genres: ["Приключение", "Экшен"] },
  { name: "Stardew Valley", kind: "Игра", description: "Новая жизнь на ферме, дружба с соседями и исследование долины.", release_year: 2016, rating: 9.3, poster_url: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1x7d.jpg", genres: ["Приключение"] },
  { name: "Hollow Knight", kind: "Игра", description: "Путешествие по древнему подземному королевству, полному тайн.", release_year: 2017, rating: 9.0, poster_url: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1rgi.jpg", genres: ["Приключение", "Экшен"] }
]

catalog.each do |attributes|
  genre_names = attributes.fetch(:genres)
  title = Title.find_or_initialize_by(name: attributes[:name], kind: attributes[:kind])
  title.update!(attributes.except(:genres))
  title.genres = genre_names.map { |name| Genre.find_or_create_by!(name: name) }
end
