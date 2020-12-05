class Node < Struct.new :prev, :next, :value
  def to_s
    "[#{prev.value} <#{value}> #{self.next.value}]"
  end
end

class Circle
  def initialize
    @list_head = Node.new(nil, nil, 0)
    @current_index = 0
    @current_node = @list_head
    @current_node.next = @current_node
    @current_node.prev = @current_node
    @size = 1
  end

  def insert(relative_ix, value) # rubocop:todo Metrics/AbcSize
    ix = (@current_index + relative_ix) % @size
    node = find_node(ix)
    ix = @size if ix == 0
    new_node = Node.new(node.prev, node, value)
    node.prev.next = new_node
    node.prev = new_node
    node.next = new_node if node.next.value == node.value
    @current_index = ix
    @current_node = new_node
    @size += 1

    raise unless @current_node.value == value
  end

  def display
    raise unless @list_head.value == 0

    node = @list_head
    result = "[size: #{@size} index: #{@current_index} value: #{@current_node.value}]" \
           " #{display_node(node)}"
    while node.next != @list_head
      node = node.next
      result += " #{display_node(node)}"
    end
    result
  end

  def display_node(node)
    node.value == @current_node.value ? "(#{node.value})" : node.value.to_s
  end

  def delete(relative_ix)
    ix = (@current_index + relative_ix) % @size
    node = find_node(ix)
    next_node = node.next
    prev_node = node.prev
    next_node.prev = prev_node
    prev_node.next = next_node
    @current_index = ix
    @current_node = node.next
    @size -= 1
    node.value
  end

  def find_node(ix)
    index = @current_index
    node = @current_node
    direction = ix <=> index
    while index != ix
      index += direction
      node = direction == 1 ? node.next : node.prev
    end
    node
  end
end

def main(nr_of_players, nr_of_marbles)
  @circle = Circle.new
  @next_marble = 1
  scores = Hash.new(0)
  loop do
    (1..nr_of_players).each do |player|
      scores[player] += insert
      return scores.values.max if @next_marble > nr_of_marbles + 1
    end
  end
end

def insert
  points = 0
  if @next_marble % 23 == 0
    points += @next_marble + @circle.delete(-7)
  else
    @circle.insert(2, @next_marble)
  end
  @next_marble += 1
  points
end

def show(nr_of_players, nr_of_marbles)
  result = main(nr_of_players, nr_of_marbles)
  debug "#{nr_of_players} players; last marble is worth #{nr_of_marbles} points: " \
        "high score is #{result}"
  result
end

if $PROGRAM_NAME == __FILE__
  raise unless show(9, 25) == 32
  raise unless show(10, 1618) == 8317
  raise unless show(13, 7999) == 146_373
  raise unless show(17, 1104) == 2764
  raise unless show(21, 6111) == 54_718
  raise unless show(30, 5807) == 37_305
  raise unless show(441, 71_032) == 393_229
  raise unless show(441, 71_032 * 100) == 3_273_405_195
end
