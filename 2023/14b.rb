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

CYCLES = 1_000_000_000

def main(input)
  history = {}
  lines = input.lines.map(&:chomp)
  first_ix, next_ix = CYCLES.times do |cycle_ix|
    lines = do_one_cycle(lines)
    break history[lines.join], cycle_ix if history.key?(lines.join)

    history[lines.join] = cycle_ix
  end
  interval = next_ix - first_ix
  remaining = (CYCLES - next_ix) % interval - 1
  remaining.times { lines = do_one_cycle(lines) }
  lines.map.with_index { _1.count('O') * (lines.length - _2) }.sum
end

def do_one_cycle(lines)
  4.times do
    tilt_north(lines)
    lines = turn(lines)
  end
  lines
end

def turn(lines) = lines.map(&:chars).transpose.map { _1.join.reverse }

def tilt_north(lines)
  loop do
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
    break unless changed
  end
end

assert_equal 64, main(EXAMPLE)
assert_equal 93_102, main(File.read('14.input'))
green 'ok'
