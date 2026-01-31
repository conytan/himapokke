class CreateTweets < ActiveRecord::Migration[7.2]
  def change
    create_table :tweets do |t|
      t.string :daimei
      t.string :shousai

      t.timestamps
    end
  end
end
