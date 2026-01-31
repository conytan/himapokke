class AddGenreToTag < ActiveRecord::Migration[7.2]
  def change
    add_column :tags, :genre, :string
  end
end
