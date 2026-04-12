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

N = 0 - 1i
S = 0 + 1i
W = -1
E = 1
DIRECTIONS = { 'N' => N, 'S' => S, 'W' => W, 'E' => E }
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
  @outside = nil
  parse(input)
  path = DIRECTIONS.map do |dir, delta|
    look_ahead = @start + delta
    if EXITS[@map[look_ahead.imag][look_ahead.real]]&.include?(OPPOSITES[dir])
      break follow([@start, look_ahead])
    end
  end
  clean_up(path)
  fill(path.compact)
  # dump
  @map.join.count(@outside == 'l' ? 'r' : 'l')
end

def fill(path)
  path.each_cons(2) do |previous, current|
    [current, previous].each do |pos|
      case current - previous
      when 1i  then paint_left_and_right(pos + 1, pos - 1)
      when -1i then paint_left_and_right(pos - 1, pos + 1)
      when 1   then paint_left_and_right(pos - 1i, pos + 1i)
      when -1  then paint_left_and_right(pos + 1i, pos - 1i)
      end
    end
  end
end

def paint_left_and_right(left, right)
  paint(left, 'l')
  paint(right, 'r')
end

def paint(pos, char)
  x = pos.real
  y = pos.imag
  if y >= @map.length || y < 0 || x >= @map[y].length || x < 0
    @outside = char
  elsif @map[y][x] == '.'
    @map[y][x] = char
    if char != @outside
      [N + W, N, N + E, W, E, S + W, S, S + E].each { |delta| paint(pos + delta, char) }
    end
  end
end

def parse(input)
  @map = input.lines.map(&:chomp)
  @map.each_with_index do |row, y|
    row.chars.each_with_index { |char, x| @start = Complex(x, y) if char == 'S' }
  end
end

def follow(visited)
  while visited.last
    next_step = EXITS[@map[visited.last.imag][visited.last.real]]
                .map { visited.last + DIRECTIONS[_1] }
                .find { !visited.include?(_1) }
    visited << next_step
  end
  visited
end

def clean_up(path)
  @map.each_with_index do |row, y|
    row.chars.length.times { |x| row[x] = '.' unless path.include?(Complex(x, y)) }
  end
end

def dump
  @map.each { |row| puts row.chars.map { _1.tr('|F7LJ-', '│┌┐└┘─') }.join }
end

p main(EXAMPLE_1) # 1
p main(EXAMPLE_2) # 1
p main(File.read('10.input')) # 477
