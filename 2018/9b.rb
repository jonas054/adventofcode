Node = Struct.new :prev, :next, :value

class Circle
  def initialize
    @current_node = Node.new(nil, nil, 0)
    @current_node.next = @current_node
    @current_node.prev = @current_node
    @size = 1
  end

  def insert(relative_ix, value)
    node = find_node(@current_node, relative_ix)
    new_node = Node.new(node.prev, node, value)
    node.prev.next = new_node
    node.prev = new_node
    @current_node = new_node
    @size += 1
  end

  def delete(relative_ix)
    node = find_node(@current_node, relative_ix)
    node.next.prev = node.prev
    node.prev.next = node.next
    @current_node = node.next
    @size -= 1
    node.value
  end

  private

  def find_node(base_node, relative_ix)
    if relative_ix == 0
      base_node
    elsif relative_ix < 0
      find_node(base_node.prev, relative_ix + 1)
    else
      find_node(base_node.next, relative_ix - 1)
    end
  end
end

def high_score(nr_of_players, nr_of_marbles)
  circle = Circle.new
  next_marble = 1
  scores = Hash.new(0)
  loop do
    (1..nr_of_players).each do |player|
      if next_marble % 23 == 0
        scores[player] += next_marble + circle.delete(-7)
      else
        circle.insert(2, next_marble)
      end
      return scores.values.max if next_marble > nr_of_marbles

      next_marble += 1
    end
  end
end

def show(nr_of_players, nr_of_marbles)
  result = high_score(nr_of_players, nr_of_marbles)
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
