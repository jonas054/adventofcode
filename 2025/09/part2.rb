# frozen_string_literal: true

EXAMPLE = <<~TEXT
  7,1
  11,1
  11,7
  9,7
  9,5
  2,5
  2,3
  7,3
TEXT

def main(input)
  red = input.lines.map { _1.chomp.split(',').map(&:to_i) }
  @red_green = Set.new
  @blue = Set.new
  @record = 0
  full_loop = red + [red[0]]
  full_loop.each_cons(2) { |(x1, y1), (x2, y2)| fill_in_green(x1, y1, x2, y2) }
  full_loop.each_cons(2) { |(x1, y1), (x2, y2)| fill_in_blue(x1, y1, x2, y2) }
  red.combination(2).each { area(_1, _2) }
  @record
end

def fill_in_green(x1, y1, x2, y2)
  if y1 == y2
    low_x, high_x = [x1, x2].minmax
    (low_x..high_x).each { @red_green << [_1, y1] }
  else
    low_y, high_y = [y1, y2].minmax
    (low_y..high_y).each { @red_green << [x1, _1] }
  end
end

def fill_in_blue(x1, y1, x2, y2)
  if y1 == y2
    low_x, high_x = [x1, x2].minmax
    (low_x..high_x).each { set_blue(_1, y1 + (x1 < x2 ? -1 : 1)) }
  else
    low_y, high_y = [y1, y2].minmax
    (low_y..high_y).each { set_blue(x1 + (y1 < y2 ? 1 : -1), _1) }
  end
end

def set_blue(x, y)
  @blue << [x, y] unless @red_green.include?([x, y])
end

def area(corner1, corner2)
  x1, y1 = corner1
  x2, y2 = corner2
  result = ((x1 - x2).abs + 1) * ((y1 - y2).abs + 1)
  return 0 if result < @record
  return 0 if outside?(x1, y1, x2, y2)

  @record = result if result > @record
  result
end

def outside?(x1, y1, x2, y2)
  low_x, high_x = [x1, x2].minmax
  low_y, high_y = [y1, y2].minmax
  (low_x..high_x).any? { @blue.include?([_1, low_y]) || @blue.include?([_1, high_y]) } ||
    (low_y..high_y).any? { @blue.include?([low_x, _1]) || @blue.include?([high_x, _1]) }
end

green main(EXAMPLE) # 24
green main(File.read('input.txt')) # 1654141440
