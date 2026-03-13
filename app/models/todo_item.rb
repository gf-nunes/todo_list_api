class TodoItem < ApplicationRecord
  belongs_to :parent, class_name: "TodoItem", optional: true

  has_many :dependents, class_name: "TodoItem", foreign_key: :parent_id, dependent: :nullify

  validates :title, :date, presence: true
end
