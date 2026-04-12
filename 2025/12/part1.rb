# frozen_string_literal: true

EXAMPLE = <<~TEXT
  0:
  ###
  ##.
  ##.

  1:
  ###
  ##.
  .##

  2:
  .##
  ###
  ##.

  3:
  ##.
  ###
  ##.

  4:
  ###
  #..
  ###

  5:
  ###
  .#.
  ###

  12x5: 1 0 1 0 3 2
TEXT

# 4x4: 0 0 0 0 2 0
# 12x5: 1 0 1 0 2 2

def main(input)
  shapes = {}
  regions = []
  shape_index = nil
  input.lines.each do |line|
    case line
    when /^(\d+):/
      shape_index = $1.to_i
      shapes[shape_index] = []
    when /^([.#]+)/
      shapes[shape_index] << $1.chars
    when /^(\d+)x(\d+):([ \d]+)/
      regions << { size: [$1.to_i, $2.to_i], indices: $3.split.map(&:to_i) }
    end
  end
  regions.count do |region|
    info region
    board = Array.new(region[:size][1]) { '.' * region[:size][0] }
    all_fit?('A', region[:indices].each_with_index.map { [shapes[_2]] * _1 }.reject(&:empty?).flatten(1), board)
  end
end

def all_fit?(char, shapes, board)
  @all_fit ||= {}
  @all_fit["all_fit?(#{char}, #{shapes.map { _1.map(&:join) }}, #{board})"] ||=
    info "all_fit?(#{char}, #{shapes.map { _1.map(&:join) }}, #{board})"
  if shapes.empty?
    true
  else
    fit_one(char, shapes[0], board) do |new_board|
      break true if all_fit?(char.succ, shapes[1..], new_board)
    end
  end
end

def fit_one(char, shape, board)
  @fit_one ||= {}
  @fit_one["fit_one(#{char}, #{shape.map(&:join)}, #{board})"] ||= begin
    # info "fit_one(#{char}, #{shape.map(&:join)}, #{board})"
    good_shape = good_place = nil
    new_boards = []
    variants(shape).any? do |variant|
      f = find_fit(variant, board)
      # puts board
      yield build_new_board(char, board, variant, f) if f
    end
  end
end

def build_new_board(char, board, good_shape, good_place)
  @build_new_board ||= {}
  @build_new_board["build_new_board(#{char}, #{board}, #{good_shape}, #{good_place})"] ||= begin
    new_board = board.map(&:dup)
    good_shape.each_with_index do |row, y|
      row.each_index do |x|
        new_board[y + good_place[:y_offset]][x + good_place[:x_offset]] = char if row[x] == '#'
      end
    end
    # puts new_board
    new_board
  end
end

def find_fit(shape, board)
  @find_fit ||= {}
  @find_fit["find_fit(#{shape.map(&:join)}, #{board})"] ||= begin
    # info "find_fit(#{shape.map(&:join)}, #{board})"
    offsets = 0.upto(board.length - shape.length)
               .to_a
               .product(0.upto(board[0].length - shape[0].length).to_a).find do |y_offset, x_offset|
      fits_in_one_place?(x_offset, y_offset, shape, board)
    end
    if offsets
      { x_offset: offsets[1], y_offset: offsets[0] }
    else
      false
    end
  end
end

def fits_in_one_place?(x_offset, y_offset, shape, board)
  @fits_in_one_place ||= {}
  @fits_in_one_place["fits_in_one_place?(#{x_offset}, #{y_offset}, #{shape.map(&:join)}, #{board})"] ||=
    # warning "fits_in_one_place?(#{x_offset}, #{y_offset}, #{shape.map(&:join)}, #{board})"
    (0...shape.length).to_a.product((0...shape[0].length).to_a).none? do |y, x|
      board[y + y_offset][x + x_offset] != '.' && shape[y][x] == '#'
    end
end

def variants(shape) = (turns(shape) + turns(shape.reverse)).uniq
def turns(shape) = [shape, shape.transpose, shape.map(&:reverse), shape.map(&:reverse).transpose]

green main(EXAMPLE)
# green main(File.read('input.txt'))
