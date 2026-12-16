# Creates the translations table that globalize's create_translation_table!
# used to make, without loading the model, so it runs with any translation
# library. Existing title and body values become the default locale's.
class TranslateNewsItems < ActiveRecord::Migration[4.2]

  def up
    return if table_exists?(:refinery_news_item_translations)

    create_table :refinery_news_item_translations do |t|
      t.references :refinery_news_item, index: true
      t.string :locale, null: false
      t.timestamps null: false
      t.string :title
      t.text :body
    end
    add_index :refinery_news_item_translations, :locale

    execute <<-SQL
      INSERT INTO refinery_news_item_translations
        (refinery_news_item_id, locale, created_at, updated_at, title, body)
      SELECT id, #{quote(I18n.default_locale.to_s)}, created_at, updated_at, title, body
      FROM refinery_news_items
    SQL
  end

  def down
    drop_table :refinery_news_item_translations
  end

end
