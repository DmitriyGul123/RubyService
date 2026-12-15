class CreatePlaylists < ActiveRecord::Migration[8.1]
  def change
    create_table :playlists do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false, limit: 80
      t.timestamps
    end

    add_index :playlists, "user_id, LOWER(name)", unique: true, name: "index_playlists_on_user_id_and_lower_name"

    create_table :playlist_items do |t|
      t.references :playlist, null: false, foreign_key: true
      t.references :title, null: false, foreign_key: true
      t.timestamps
    end

    add_index :playlist_items, %i[playlist_id title_id], unique: true
  end
end
