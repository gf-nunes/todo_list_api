module TodoItems
    class UpdateDateService
      def initialize(item, params)
        @item = item
        @new_date = Date.parse(params[:date].to_s)
      end
  
      def call
        offset = (@new_date - @item.date).to_i
  
        TodoItem.transaction do
          update_recursively(@item, offset)
        end
      end
  
      private
  
      def update_recursively(current_item, offset)
        current_item.update!(date: current_item.date + offset)
  
        current_item.dependents.each do |dependent|
          update_recursively(dependent, offset)
        end
      end
    end
  end