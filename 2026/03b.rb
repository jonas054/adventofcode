EXAMPLE = <<~TEXT
  #...#
  .....
  .....
  .....
  #...#

  .#...
  ....#
  .....
  #....
  ...#.

  ..#..
  .....
  #...#
  .....
  ..#..

  ....#..
  .......
  #......
  .......
  ......#
  .......
  ..#....

  #..#..#
  .......
  .......
  #..#..#
  .......
  .......
  #..#..#
TEXT

def process(text)
  text.split("\n\n").map { it.split("\n") }
end

def count_squares(map)
  # warning map.size.times.to_a.product(map[0].size.times.to_a)
  green map: map
  map.size.times.to_a.product(map[0].size.times.to_a).sum do |y, x|
    map[y][x] == '#' ? count_squares_for(map, x, y) : 0
  end
end

# Count how many squares have (x, y) as the upper left corner.
# .#... x, y
# ....# x1, y1
# .....
# #.... x2, y2
# ...#. x3, y3
def count_squares_for(map, x, y)
  width = map[y].length
  warning x: x, y: y
  result = 0.upto(width * 2).sum do |rotation|
    # error
    (x + 1).upto(width - 1).count do |x1|
      y1 = y + rotation
      break if y1 >= width

      # green x1: x1, y1: y1
      next unless map[y1][x1] == '#'

      # green 1
      x2 = x - rotation
      y2 = x1 - x + y
      break if x2 < 0 || y2 >= width
      next unless map[y2][x2] == '#'

      # green 2
      x3 = x1 - rotation
      y3 = y2 + rotation
      break if x3 < 0 || y3 >= width

      green rotation => [x3, y3]
      map[y3][x3] == '#'
    end || 0
  end
  info result: result
  result
end

process(EXAMPLE).each { green count_squares(it) }
# p count_squares(process(File.read('03.txt')).flatten)
