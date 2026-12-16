class AddExpirationDateToNewsItems < ActiveRecord::Migration[4.2]

  def up
    unless column_exists?(:refinery_news_items, :expiration_date)
      add_column :refinery_news_items, :expiration_date, :datetime
    end
  end

  def down
    if column_exists?(:refinery_news_items, :expiration_date)
      remove_column :refinery_news_items, :expiration_date
    end
  end

end
