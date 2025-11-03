defmodule VonKTest do
  use ExUnit.Case
  doctest VonK

  test "greets the world" do
    assert VonK.hello() == :world
  end
end
