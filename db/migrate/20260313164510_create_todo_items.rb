class CreateTodoItems < ActiveRecord::Migration[8.0]
  def change
    create_table :todo_items do |t|
      t.string :title
      t.date :date
      t.references :parent, foreign_key: { to_table: :todo_items }

      t.timestamps
    end
  end
end
