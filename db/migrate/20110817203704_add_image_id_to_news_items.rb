class AddImageIdToNewsItems < ActiveRecord::Migration[4.2]

  def up
    unless column_exists?(:refinery_news_items, :image_id)
      add_column :refinery_news_items, :image_id, :integer
    end
  end

  def down
    remove_column :refinery_news_items, :image_id
  end

end
