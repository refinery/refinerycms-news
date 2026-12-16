require 'acts_as_indexed'
require 'friendly_id'
require 'friendly_id/mobility'

module Refinery
  module News
    class Item < Refinery::Core::BaseModel
      extend FriendlyId
      extend Mobility

      translates :title, :body, :slug

      # alias_attribute only covers database columns since Rails 7.1, and
      # body is a translated attribute, so alias it by hand.
      def content
        body
      end

      def content=(value)
        self.body = value
      end

      validates :title, :content, :publish_date, :presence => true

      validates :source, length: {maximum: 255}, allow_blank: true

      acts_as_indexed :fields => [:title, :body]

      default_scope proc { order "publish_date DESC" }

      friendly_id :title, :use => [:slugged, :mobility]

      # If title changes tell friendly_id to regenerate slug when saving record
      def should_generate_new_friendly_id?
        title_changed?
      end

      def not_published? # has the published date not yet arrived?
        publish_date > Time.now
      end

      def next
        self.class.next(self).first
      end

      def prev
        self.class.previous(self).first
      end

      class << self
        def by_archive(archive_date)
          where(:publish_date => archive_date.beginning_of_month..archive_date.end_of_month)
        end

        def by_year(archive_year)
          where(:publish_date => archive_year.beginning_of_year..archive_year.end_of_year)
        end

        def all_previous
          where(['publish_date <= ?', Time.now.beginning_of_month])
        end

        def next(item)
          where("publish_date > ?", item.publish_date).reorder("publish_date ASC")
        end

        def previous(item)
          where("publish_date < ?", item.publish_date)
        end

        def not_expired
          where(arel_table[:expiration_date].eq(nil).or(arel_table[:expiration_date].gt(Time.now)))
        end

        def published
          not_expired.where("publish_date < ?", Time.now)
        end

        def latest(limit = 10)
          published.limit(limit)
        end

        def live
          not_expired.where("publish_date <= ?", Time.now)
        end

        def archived
          where("publish_date <= ?", Time.now)
        end

        # rejects any page that has not been translated to the current locale.
        def translated
          includes(:translations).where(
            Translation.arel_table[:locale].eq(::Mobility.locale)
          ).where(
            arel_table[:id].eq(Translation.arel_table[:refinery_news_item_id])
          ).references(:translations)
        end

        def teasers_enabled?
          Refinery::Setting.find_or_set(:teasers_enabled, true, :scoping => 'news')
        end

        def teaser_enabled_toggle!
          currently = Refinery::Setting.find_or_set(:teasers_enabled, true, :scoping => 'news')
          Refinery::Setting.set(:teasers_enabled, :value => !currently, :scoping => 'news')
        end
      end

    end
  end
end
