require "minitest/autorun"
require_relative "todos_controller"

class TodoListTest < Minitest::Test
  def test_initialize
    todo = TodosController.new
    assert_equal [], todo.tasks
  end
end
