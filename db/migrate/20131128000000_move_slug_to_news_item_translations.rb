class MoveSlugToNewsItemTranslations < ActiveRecord::Migration[4.2]
  def up
    # Fix index problem if this is rolled back
    remove_index :refinery_news_item_translations, :refinery_news_item_id
    add_index :refinery_news_item_translations, :refinery_news_item_id, :name => :index_refinery_news_item_translations_fk

    add_column :refinery_news_item_translations, :slug, :string

    # Copy each item's slug to its translations.
    execute <<-SQL
      UPDATE refinery_news_item_translations
      SET slug = (
        SELECT slug FROM refinery_news_items
        WHERE refinery_news_items.id = refinery_news_item_translations.refinery_news_item_id
      )
    SQL
  end

  def down
    # Move a slug back to each news item, preferring any translation's.
    execute <<-SQL
      UPDATE refinery_news_items
      SET slug = (
        SELECT MAX(slug) FROM refinery_news_item_translations
        WHERE refinery_news_item_translations.refinery_news_item_id = refinery_news_items.id
      )
    SQL

    remove_column :refinery_news_item_translations, :slug
    remove_index :refinery_news_item_translations, :name => :index_refinery_news_item_translations_fk
    add_index :refinery_news_item_translations, :refinery_news_item_id
  end
end
