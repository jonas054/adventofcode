EXAMPLE = <<~TEXT
  O....#....
  O.OO#....#
  .....##...
  OO.#O....O
  .O.....O#.
  O.#..O.#.#
  ..O..#O..O
  .......O..
  #....###..
  #OO..#....
TEXT

def main(input)
  lines = input.lines.map(&:chomp)
  nil while tilt_north(lines)
  lines.map.with_index { _1.count('O') * (lines.length - _2) }.sum
end

def tilt_north(lines)
  changed = false
  (lines.length - 1).downto(1) do |row_ix|
    current_line = lines[row_ix]
    next_line = lines[row_ix - 1]
    current_line.length.times do |ix|
      next unless current_line[ix] == 'O' && next_line[ix] == '.'

      current_line[ix] = '.'
      next_line[ix] = 'O'
      changed = true
    end
  end
  changed
end

assert_equal 136, main(EXAMPLE)
assert_equal 109_385, main(File.read('14.input'))
green 'ok'
