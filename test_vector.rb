require 'test/unit'
require './vector'

class TestVector < Test::Unit::TestCase
  def xtest_overlaps_equal
    assert_true Vector(1..2, 1..2, 1..2).overlaps?(Vector(1..2, 1..2, 1..2))
  end

  def xtest_overlaps_intersecting
    assert_true Vector(1..2, 1..2, 1..2).overlaps?(Vector(2..3, 2..3, 2..3))
  end

  def xtest_overlaps_disparate
    assert_false Vector(1..2, 1..2, 1..2).overlaps?(Vector(3..4, 3..4, 3..4))
    assert_false Vector(1..2, 1..2, 1..2).overlaps?(Vector(1..2, 1..2, 3..4))
  end

  def test_split_on_intersecting
    assert_equal [Vector(1..1, 1..1, 1..1),
                  Vector(2..2, 1..1, 1..1),
                  Vector(1..1, 2..2, 1..1),
                  Vector(2..2, 2..2, 1..1),
                  Vector(1..1, 1..1, 2..2),
                  Vector(2..2, 1..1, 2..2),
                  Vector(1..1, 2..2, 2..2)],
                 Vector(1..2, 1..2, 1..2).split_on(Vector(2..3, 2..3, 2..3))
  end

  def test_split_on_inner_part
    assert_equal [Vector(1..1, 1..1, 1..1),
                  Vector(2..4, 1..1, 1..1),
                  Vector(1..1, 2..4, 1..1),
                  Vector(2..4, 2..4, 1..1),
                  Vector(1..1, 1..1, 2..4),
                  Vector(2..4, 1..1, 2..4),
                  Vector(1..1, 2..4, 2..4)],
                 Vector(1..4, 1..4, 1..4).split_on(Vector(2..3, 2..3, 2..3))
  end

  def test_split_on_enclosing
    assert_equal [], Vector(2..3, 2..3, 2..3).split_on(Vector(1..4, 1..4, 1..4))
  end
end
