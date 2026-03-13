class Api::V1::TodoItemsController < ApplicationController
    before_action :set_todo_item, only: [:update, :destroy]
  
    def index
      @todo_items = TodoItem.all
      render json: @todo_items.as_json(include: :parent)
    end
  
    def create
      @todo_item = TodoItem.new(todo_params)
      if @todo_item.save
        render json: @todo_item, status: :created
      else
        render json: @todo_item.errors, status: :unprocessable_entity
      end
    end
  
    def update
      service = TodoItems::UpdateDateService.new(@todo_item, todo_params)
      
      if service.call
        render json: @todo_item
      else
        render json: { error: "Erro ao atualizar" }, status: :unprocessable_entity
      end
    end
  
    def destroy
      @todo_item.destroy
      head :no_content
    end
  
    private
  
    def set_todo_item
      @todo_item = TodoItem.find(params[:id])
    end
  
    def todo_params
      params.require(:todo_item).permit(:title, :date, :parent_id)
    end
  end