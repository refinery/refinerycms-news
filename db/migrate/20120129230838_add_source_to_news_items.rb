# This migration comes from refinery_news (originally 7)
class AddSourceToNewsItems < ActiveRecord::Migration[4.2]

  def up
    unless column_exists?(:refinery_news_items, :source)
      add_column :refinery_news_items, :source, :string
    end
  end

  def down
    if column_exists?(:refinery_news_items, :source)
      remove_column :refinery_news_items, :source
    end
  end

end
