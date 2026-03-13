require 'rails_helper'

RSpec.describe TodoItems::UpdateDateService do
  let(:tarefa_a) { TodoItem.create!(title: "Tarefa A", date: "2025-10-20") }
  let!(:tarefa_b) { TodoItem.create!(title: "Tarefa B", date: "2025-10-21", parent: tarefa_a) }

  describe "#call" do
    it "reajusta a data do dependente proporcionalmente (Exemplo do Desafio)" do
      
      new_date = Date.parse("2025-10-25")
      
      TodoItems::UpdateDateService.new(tarefa_a, { date: new_date }).call

      expect(tarefa_b.reload.date.to_s).to eq("2025-10-26")
    end
  end
end