require 'test/unit'
require 'rainbow'
require '../2020/debugging'
require './9b'

# Test the Circle class
class Test9b < Test::Unit::TestCase
  def test_find_node
    circle = Circle.new
    node = circle.find_node(0)
    assert_equal 0, node.value
    assert_equal node, node.next
    assert_equal node, node.prev
  end
end
