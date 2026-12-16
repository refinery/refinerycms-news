class AddExternalUrlToNewsItems < ActiveRecord::Migration[4.2]

  def up
    unless column_exists?(:refinery_news_items, :external_url)
      add_column :refinery_news_items, :external_url, :string
    end
  end

  def down
    if column_exists?(:refinery_news_items, :external_url)
      remove_column :refinery_news_items, :external_url
    end
  end

end
