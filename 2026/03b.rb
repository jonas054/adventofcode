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

def process(text) = text.split("\n\n").map { it.split("\n") }

def count_squares(map)
  map.size.times.to_a.product(map[0].size.times.to_a).sum do |y, x|
    map[y][x] == '#' ? count_squares_for(map, x, y) : 0
  end
end

# Count how many squares have (x, y) as the upper left corner.
#
# .#...  (x, y)
# ....#  (x1, y1) rotation = 1, meaning that y1 = y + 1
# .....
# #....  (x2, y2)
# ...#.  (x3, y3)
def count_squares_for(map, x, y)
  width = map[y].length
  (0...width).sum do |rotation|
    (x + 1).upto(width - 1).count do |x1|
      next unless hash_mark?(map, x1, y + rotation) # (x1, y1)

      y2 = x1 - x + y
      hash_mark?(map, x - rotation, y2) && # (x2, y2)
        hash_mark?(map, x1 - rotation, y2 + rotation) # (x3, y3)
    end
  end
end

def hash_mark?(map, x, y) = x >= 0 && y < map.length && map[y][x] == '#'

process(EXAMPLE).each { green count_squares(it) }
p count_squares(process(File.read('03.txt')).flatten) # 1147
