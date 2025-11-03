defmodule VonK.SegmentTest do
  use ExUnit.Case
  alias VonK.Segment

  describe "subdivise/1" do
    test "subdivise un segment simple" do
      segment = Segment.new({0, 0}, {3, 0})
      result = Segment.subdivise(segment)

      assert length(result) == 4
    end

    test "le 1er point reste inchangé" do
      segment = Segment.new({0, 0}, {3, 0})
      [first_seg | _] = Segment.subdivise(segment)

      assert first_seg.a == {0, 0}
    end

    test "le dernier point reste inchangé" do
      segment = Segment.new({0, 0}, {3, 0})

      last_seg =
        Segment.subdivise(segment)
        |> List.last()

      assert last_seg.b == {3, 0}
    end
  end

  describe "ratio_at" do
    test "calculates point at ratio 1/3" do
      segment = Segment.new({0, 0}, {3, 0})
      point_c = Segment.ratio_at(segment, 1 / 3)
      assert point_c == {1.0, 0.0}
    end
  end


  describe "rotate_segment/2" do
    test "rotate un segment de 60 degrés autour de a" do
      segment = Segment.new {0, 0}, {1, 0}
      rotated = Segment.rotate_segment(segment, 60)
      assert rotated.a == {0, 0}
      assert_in_delta elem(rotated.b, 0), 0.5, 0.0001
      assert_in_delta elem(rotated.b, 1), 0.8660254037844386, 0.0001
    end
  end
end

# describe point_at_ratio
#
# describe rotate_vector/2
