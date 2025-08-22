defmodule LiveFormTest do
  use ExUnit.Case
  doctest LiveForm

  test "greets the world" do
    assert LiveForm.hello() == :world
  end
end
