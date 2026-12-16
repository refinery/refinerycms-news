module Refinery
  module News
    module Admin
      class ItemsController < ::Refinery::AdminController

        crudify :'refinery/news/item', :order => "publish_date DESC", :exclude_from_find => :show

        private

          def item_params
            params.require(:item).permit(:title, :body, :content, :source, :publish_date, :expiration_date)
          end

      end
    end
  end
end
