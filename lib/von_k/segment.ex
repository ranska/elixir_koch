defmodule VonK.Segment do
  @moduledoc """
  Representé un segment pour le floon de koch
  """

  defstruct [:a, :b]

  def new(a, b) do
    %__MODULE__{a: a, b: b}
  end

  def subdivise(%__MODULE__{a: a, b: b}) do
    #
    c   = ratio_at(%__MODULE__{a: a, b: b}, 1/3)
    d   = ratio_at(%__MODULE__{a: a, b: b}, 2/3)
    #
    c_e = rotate_segment %__MODULE__{a: c, b: d}, 60
    e_d = rotate_segment %__MODULE__{a: c, b: d}, -60
    [
      new(a, d),
      c_e,
      e_d,
      new(d, b)
    ]
  end

  def ratio_at(%__MODULE__{a: a, b: b}, ratio) do
    {
      elem(a, 0) + ratio * (elem(b, 0) - elem(a, 0)),
      elem(a, 1) + ratio * (elem(b, 1) - elem(a, 1))
    }
  end


  def rotate_segment(%__MODULE__{a: a, b: b}, degrees) do
    {dx, dy} = {elem(b, 0) - elem(a, 0), elem(b, 1) - elem(a, 1)}
    {rx, ry} = rotate_vector({dx, dy}, degrees)
    new_b = {elem(a, 0) + rx, elem(a, 1) + ry}
    new(a, new_b)
  end

  defp rotate_vector({x, y}, degrees) do
    radians = degrees * :math.pi / 180
    cos = :math.cos(radians)
    sin = :math.sin(radians)
    {x * cos - y * sin, x * sin + y * cos}
  end

end
