class CreateTweets < ActiveRecord::Migration[7.2]
  def change
    create_table :tweets do |t|
      t.string :title
      t.text :body
      t.string :product_name
      t.string :product_url

      t.timestamps
    end
  end
end
