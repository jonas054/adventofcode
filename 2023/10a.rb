EXAMPLE_1 = <<~TEXT
  .....
  .S-7.
  .|.|.
  .L-J.
  .....
TEXT

EXAMPLE_2 = <<~TEXT
  ..F7.
  .FJ|.
  SJ.L7
  |F--J
  LJ...
TEXT

DIRECTIONS = {
  'N' => Complex(0, -1),
  'S' => Complex(0, 1),
  'W' => Complex(-1, 0),
  'E' => Complex(1, 0)
}
OPPOSITES = { 'N' => 'S', 'S' => 'N', 'E' => 'W', 'W' => 'E' }
EXITS = {
  '-' => %w[E W],
  '|' => %w[N S],
  '7' => %w[W S],
  'F' => %w[E S],
  'J' => %w[N W],
  'L' => %w[N E]
}

def main(input)
  @map = {}
  input.lines.map(&:chomp).each_with_index do |row, y|
    row.chars.each_with_index do |char, x|
      @map[Complex(x, y)] = char
      @start = Complex(x, y) if char == 'S'
    end
  end
  length = DIRECTIONS.map do |dir, delta|
    look_ahead = @start + delta
    if EXITS[@map[look_ahead]]&.include?(OPPOSITES[dir])
      break follow([@start, look_ahead]).length
    end
  end
  length / 2
end

def follow(visited)
  while visited.last
    next_step = EXITS[@map[visited.last]].map { visited.last + DIRECTIONS[_1] }
                                         .reject { visited.include?(_1) }
                                         .first
    visited << next_step
  end
  visited
end

p main(EXAMPLE_1) # 4
p main(EXAMPLE_2) # 8
p main(File.read('10.input')) # 6599
