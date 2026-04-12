require './vector'

EXAMPLE = <<~TEXT.freeze
  #############
  #...........#
  ###B#C#B#D###
    #A#D#C#A#
    #########
TEXT

EXAMPLE0 = <<~TEXT.freeze
  #############
  #...........#
  ###A#B#D#C###
    #A#B#C#D#
    #########
TEXT

HOME = { 'A' => 3, 'B' => 5, 'C' => 7, 'D' => 9 }.freeze
SCORING = { 'A' => 1, 'B' => 10, 'C' => 100, 'D' => 1000 }.freeze

def main(input)
  house = parse(input.lines.map(&:chomp))
  paths = possible_paths(house)
  best_of(paths)
end

def parse(lines)
  house = {}
  lines.each_with_index do |line, row|
    line.chars.each_with_index do |char, column|
      house[Vector(column, row)] = char if char =~ /[ABCD]/
    end
  end
  house
end

def possible_paths(house)
  return [[:home]] if house.all? { |pos, amphipod| HOME[amphipod] == pos.x }

  @cache ||= {}
  @cache[house] ||= begin
    paths = []
    house.each do |position, amphipod|
      info amphipod => position.to_2d if caller.length < 16
      x, y = position.x, position.y
      home_column = HOME[amphipod]
      if x == home_column
        next if y == 3 # Already home.
        next if house[Vector(x, 3)] == amphipod # Already home.
      end
      next if occupied?(house, x, y - 1) # Exit of room is blocked.

      if y == 2 || y == 3 && free?(house, x, 2)
        (x - 1).downto(1) do |column|
          break if occupied?(house, column, 1)

          move(paths, house, position, column, 1)
        end

        (x + 1).upto(11) do |column|
          break if occupied?(house, column, 1)

          move(paths, house, position, column, 1)
        end
      elsif y == 1
        columns_to_pass =
          x < home_column ? (x + 1)...home_column : (home_column + 1)...x
        if columns_to_pass.none? { occupied?(house, _1, 1) } && free?(house, home_column,
                                                                      2)
          destination_row = if free?(house, home_column, 3)
                              3
                            elsif house[Vector(home_column, 3)] == amphipod
                              2
                            end
          if destination_row
            move(paths, house, position, home_column,
                 destination_row)
          end
        end
      end
    end

    # draw(house).each { green _1.chomp } unless paths.empty?
    paths.empty? ? [:dead_end] : paths
  end
end

def free?(house, x, y) = !occupied?(house, x, y)
def occupied?(house, x, y) = house.key?(Vector(x, y))

def move(paths, house, from, to_x, to_y)
  return if to_y == 1 && [3, 5, 7, 9].include?(to_x) # Not allowed to stop outside a room.

  to = Vector(to_x, to_y)
  possible_paths(house.merge(to => house[from]).reject { _1 == from }).each do |next_path|
    unless next_path == :dead_end
      paths << [{ from => { to: to, amphipod: house[from] } }] + next_path
    end
  end
end

def draw(house)
  lines = <<~TEXT.lines
    #############
    #...........#
    ###.#.#.#.###
      #.#.#.#.#
      #########
  TEXT
  house.each { |position, amphipod| lines[position.y][position.x] = amphipod }
  lines
end

def best_of(paths)
  raise unless paths.map(&:last).uniq == [:home]

  paths.map { _1[0..-2] }.map do |path|
    path.map do |hash|
      from, value = hash.first.to_a
      from.manhattan_distance_to(value[:to]) * SCORING[value[:amphipod]]
    end
  end.map(&:sum).min
end

green main(EXAMPLE) if $PROGRAM_NAME == __FILE__
