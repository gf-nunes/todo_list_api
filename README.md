# TODO List API

Esta é uma API REST robusta desenvolvida em Ruby on Rails para a gestão de tarefas.

O projeto foi estruturado da seguinte forma:

1. Service Objects (Separação de Responsabilidades): A lógica de reajuste recursivo foi isolada em "app/services/todo_items/update_date_service.rb". Isto mantém os modelos leves e os controllers focados apenas na gestão de pedidos HTTP.

2. Recursividade e Transações: O sistema utiliza um algoritmo recursivo para propagar alterações de data para todos os dependentes. Toda a operação é executada dentro de uma Base de Dados Transaction, garantindo que, se houver uma falha, nenhuma data seja alterada (Atomicidade).

3. Integridade Referencial: Foi adotada a estratégia de dependent: :nullify. Caso um item "pai" seja removido, os itens dependentes permanecem no sistema, mas a sua referência de dependência é limpa, cumprindo o requisito de integridade sem causar perda indesejada de dados.

4. TDD com RSpec: O desenvolvimento seguiu o ciclo Red-Green-Refactor. O cenário principal descrito no desafio (Tarefa A alterando a Tarefa B) está totalmente coberto por testes unitários automatizados.

## Tecnologias

* Linguagem: Ruby 3.x
* Framework: Rails 7.x (API Mode)
* Base de Dados: SQLite
* Testes: RSpec


## Como Executar o Projeto

1. Instalar Dependências
```
bundle install
```

2. Configurar a Base de Dados
```
rails db:create
rails db:migrate
```

3. Iniciar o Servidor
```
rails server
```


A API ficará disponível em http://localhost:3000.

## Como Executar os Testes

Para validar a lógica de negócio e os reajustes automáticos:
```
bundle exec rspec
```