# This migration comes from refinery_news (originally 8)
class TranslateSource < ActiveRecord::Migration[4.2]

  def up
    unless column_exists?(:refinery_news_item_translations, :source)
      add_column :refinery_news_item_translations, :source, :string
    end
  end

  def down
    if column_exists?(:refinery_news_item_translations, :source)
      remove_column :refinery_news_item_translations, :source
    end
  end

end
