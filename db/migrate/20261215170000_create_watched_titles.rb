class CreateWatchedTitles < ActiveRecord::Migration[8.1]
  def change
    create_table :watched_titles do |t|
      t.references :user, null: false, foreign_key: true
      t.references :title, null: false, foreign_key: true
      t.timestamps
    end

    add_index :watched_titles, %i[user_id title_id], unique: true
  end
end
