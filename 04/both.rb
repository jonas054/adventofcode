# frozen_string_literal: true

EXAMPLE = <<~TEXT
  ..@@.@@@@.
  @@@.@.@.@@
  @@@@@.@.@@
  @.@@@@..@.
  @@.@@@@.@@
  .@@@@@@@.@
  .@.@.@.@@@
  @.@@@.@@@@
  .@@@@@@@@.
  @.@.@@@.@.
TEXT

DIRECTIONS = [
  -1 - 1i, -1, -1 + 1i,
  0 - 1i, 0 + 1i,
  1 - 1i, 1, 1 + 1i
].freeze

def main(input, break_immediately)
  board = input.lines.map(&:chomp)
  total = 0
  loop do
    result = run(board, false)
    return result if break_immediately
    return total if result.zero?

    run(board, true)

    total += result
  end
  total
end

def run(board, clean_up)
  height = board.length
  accessible_rolls = 0
  (0...height).each do |y|
    width = board[y].length
    (0...width).each do |x|
      if clean_up
        board[y][x] = '.' if board[y][x] == 'x'
        next
      end
      neighbors = DIRECTIONS.map { [y + _1.imag, x + _1.real] }.count do |ny, nx|
        (0...height).cover?(ny) && (0...width).cover?(nx) && %w[@ x].include?(board[ny][nx])
      end
      if board[y][x] == '@' && neighbors < 4
        accessible_rolls += 1
        board[y][x] = 'x'
      end
    end
  end
  accessible_rolls
end

green main(EXAMPLE, true) # 13
green main(File.read('input.txt'), true) # 1449

green main(EXAMPLE, false) # 43
green main(File.read('input.txt'), false) # 8746
