FactoryBot.define do
  factory :todo_item do
    title { "MyString" }
    date { "2026-03-13" }
    parent { nil }
  end
end
