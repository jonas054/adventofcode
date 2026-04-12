EXAMPLE = <<~TEXT.freeze
  >>><<><>><<<>><>>><<<>>><<<><<<>><>><<>>
TEXT

ROCKS = <<~TEXT.split(/\n\n/).map(&:split)
  ####

  .#.
  ###
  .#.

  ..#
  ..#
  ###

  #
  #
  #
  #

  ##
  ##
TEXT

BOARD_WIDTH = 7
BOARD_MAX_HEIGHT = 50
EMPTY_ROW = '.' * BOARD_WIDTH

def main(input)
  jets = input.lines.first.chomp.chars
  @jet_ix = -1
  @board = []
  highest_rock = 0
  2022.times { highest_rock = release_one_rock(_1, highest_rock, jets) }
  green highest_rock
end

def release_one_rock(rock_ix, highest_rock, jets)
  rock = ROCKS[rock_ix % ROCKS.size]
  rock_width = rock.map(&:length).max
  position = Complex(2, highest_rock + 3 + rock.size)
  resize_board(rock)
  @board_top = position.imag
  draw(rock, position, '@')
  loop do
    position = move_sideways(rock, rock_width, jets, position)
    if blocked_below?(position, rock)
      draw(rock, position, '#')
      highest_rock = [highest_rock, position.imag].max
      break
    end

    position = move_downwards(rock, position)
    # print "\033[0;0H"
    # print "\033[2J"
    # info @board.join("\n            ")
    # sleep 0.05
  end
  highest_rock
end

def resize_board(rock)
  @board.shift while @board[0] == EMPTY_ROW
  (rock.size + 3).times { @board.unshift(EMPTY_ROW.dup) }
  @board.pop until @board.size <= BOARD_MAX_HEIGHT
end

def move_sideways(rock, rock_width, jets, position)
  movement = case jets[(@jet_ix += 1) % jets.length]
             when '<' then blocked_to_the_left?(position) ? 0 : -1
             when '>' then blocked_to_the_right?(position, rock_width) ? 0 : 1
             end
  move(rock, position, position + movement)
end

def move_downwards(rock, position) = move(rock, position, position - 1i)

def move(rock, old_position, position)
  draw(rock, old_position, '.')
  draw(rock, position, '@')
  position
end

def draw(rock, position, draw_char)
  rock.each_with_index do |row, row_ix|
    row.chars.each_with_index do |rock_char, char_ix|
      next if rock_char == '.'

      @board[@board_top - position.imag + row_ix][position.real + char_ix] = draw_char
    end
  end
end

def blocked_below?(position, rock)
  position.imag + rock.size <= 2 || (0...(@board.size - 1)).any? do |row_ix|
    (0...@board[row_ix].length).any? do |char_ix|
      @board[row_ix][char_ix] == '@' && @board[row_ix + 1][char_ix] == '#'
    end
  end
end

def blocked_to_the_left?(position)
  position.real == 0 || @board.any? { _1.include?('#@') }
end

def blocked_to_the_right?(position, rock_width)
  position.real + rock_width == BOARD_WIDTH || @board.any? { _1.include?('@#') }
end

if $PROGRAM_NAME == __FILE__
  main(EXAMPLE) # 3068
  main(File.read('17.input')) # 3106
end
