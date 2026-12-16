class RemoveImageIdAndExternalUrlFromNews < ActiveRecord::Migration[4.2]
  def up
    if column_exists?(:refinery_news_items, :external_url)
      remove_column :refinery_news_items, :external_url
    end
    if column_exists?(:refinery_news_items, :image_id)
      remove_column :refinery_news_items, :image_id
    end
  end

  def down
    unless column_exists?(:refinery_news_items, :external_url)
      add_column :refinery_news_items, :external_url, :string
    end
    unless column_exists?(:refinery_news_items, :image_id)
      add_column :refinery_news_items, :image_id, :integer
    end
  end
end
