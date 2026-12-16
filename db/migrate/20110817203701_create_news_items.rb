class CreateNewsItems < ActiveRecord::Migration[4.2]

  def up
    create_table :refinery_news_items do |t|
      t.string :title
      t.text :body
      t.datetime :publish_date

      t.timestamps
    end

    add_index :refinery_news_items, :id
  end

  def down
    drop_table :refinery_news_items
  end

end
