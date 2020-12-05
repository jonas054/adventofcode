require 'test/unit'
require 'rainbow'
require '../2020/debugging'
require './9b'

# Test the Circle class
class Test9b < Test::Unit::TestCase
  def test_display
    circle = Circle.new
    assert_equal '[size: 1 index: 0 value: 0] (0)', circle.display
    circle.insert(2, 1)
    assert_equal '[size: 2 index: 1 value: 1] 0 (1)', circle.display
    circle.insert(2, 2)
    assert_equal '[size: 3 index: 1 value: 2] 0 (2) 1', circle.display
    circle.insert(2, 3)
    assert_equal '[size: 4 index: 3 value: 3] 0 2 1 (3)', circle.display
    circle.insert(2, 4)
    assert_equal '[size: 5 index: 1 value: 4] 0 (4) 2 1 3', circle.display
  end

  def test_find_node
    circle = Circle.new
    node = circle.find_node(0)
    assert_equal 0, node.value
    assert_equal node, node.next
    assert_equal node, node.prev
  end
end
