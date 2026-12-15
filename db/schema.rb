# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_15_170000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "genres", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_genres_on_name", unique: true
  end

  create_table "playlist_items", force: :cascade do |t|
    t.bigint "playlist_id", null: false
    t.bigint "title_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["playlist_id", "title_id"], name: "index_playlist_items_on_playlist_id_and_title_id", unique: true
    t.index ["playlist_id"], name: "index_playlist_items_on_playlist_id"
    t.index ["title_id"], name: "index_playlist_items_on_title_id"
  end

  create_table "playlists", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "name", limit: 80, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "user_id, lower((name)::text)", name: "index_playlists_on_user_id_and_lower_name", unique: true
    t.index ["user_id"], name: "index_playlists_on_user_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.bigint "title_id", null: false
    t.bigint "user_id", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "rating", default: 5, null: false
    t.index ["title_id"], name: "index_reviews_on_title_id"
    t.index ["user_id", "title_id"], name: "index_reviews_on_user_id_and_title_id", unique: true
    t.index ["user_id"], name: "index_reviews_on_user_id"
  end

  create_table "solid_cable_messages", force: :cascade do |t|
    t.binary "channel", null: false
    t.binary "payload", null: false
    t.datetime "created_at", null: false
    t.bigint "channel_hash", null: false
    t.index ["channel_hash"], name: "index_solid_cable_messages_on_channel_hash"
    t.index ["created_at"], name: "index_solid_cable_messages_on_created_at"
  end

  create_table "title_genres", force: :cascade do |t|
    t.bigint "title_id", null: false
    t.bigint "genre_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["genre_id"], name: "index_title_genres_on_genre_id"
    t.index ["title_id", "genre_id"], name: "index_title_genres_on_title_id_and_genre_id", unique: true
    t.index ["title_id"], name: "index_title_genres_on_title_id"
  end

  create_table "titles", force: :cascade do |t|
    t.string "name", null: false
    t.string "kind", null: false
    t.text "description", null: false
    t.integer "release_year", null: false
    t.decimal "rating", precision: 3, scale: 1, null: false
    t.string "poster_url", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["kind"], name: "index_titles_on_kind"
    t.index ["name", "kind"], name: "index_titles_on_name_and_kind", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "username", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "admin", default: false, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  create_table "watched_titles", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "title_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["title_id"], name: "index_watched_titles_on_title_id"
    t.index ["user_id", "title_id"], name: "index_watched_titles_on_user_id_and_title_id", unique: true
    t.index ["user_id"], name: "index_watched_titles_on_user_id"
  end

  create_table "watchlist_items", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "title_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["title_id"], name: "index_watchlist_items_on_title_id"
    t.index ["user_id", "title_id"], name: "index_watchlist_items_on_user_id_and_title_id", unique: true
    t.index ["user_id"], name: "index_watchlist_items_on_user_id"
  end

  add_foreign_key "playlist_items", "playlists"
  add_foreign_key "playlist_items", "titles"
  add_foreign_key "playlists", "users"
  add_foreign_key "reviews", "titles"
  add_foreign_key "reviews", "users"
  add_foreign_key "title_genres", "genres"
  add_foreign_key "title_genres", "titles"
  add_foreign_key "watched_titles", "titles"
  add_foreign_key "watched_titles", "users"
  add_foreign_key "watchlist_items", "titles"
  add_foreign_key "watchlist_items", "users"
end
