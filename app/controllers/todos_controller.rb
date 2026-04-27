class TodosController < ApplicationController
  def index
    @tasks = Todo.all
  end

  def show
    @task = Todo.find(params[:id])
  end

  def new
    @task = Todo.new
  end

  def create
    @task = Todo.new(todo_params)
    if @task.save
      redirect_to @task, notice: "สร้าง Todo สำเร็จ!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @task = Todo.find(params[:id])
  end

  def update
    @task = Todo.find(params[:id])
    if @task.update(todo_params)
      redirect_to @task, notice: "อัปเดตสำเร็จ!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task = Todo.find(params[:id])
    @task.destroy
    redirect_to todos_path, notice: "ลบสำเร็จ!"
  end

  private

  def todo_params
    params.require(:todo).permit(:title, :completed)
  end
end
