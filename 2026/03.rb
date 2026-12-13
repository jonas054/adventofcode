EXAMPLE = <<~TEXT
  #...#
  .....
  .....
  .....
  #...#

  .#..#
  .....
  .....
  .#..#
  .....

  .....
  .....
  .##..
  .##..
  .....

  #.###
  .##.#
  ##.##
  .#.#.
  .##.#

  #..#
  .##.
  .##.
  #..#

  #...#
  .....
  ..#.#
  .....
  #.#.#

  #...#..
  .......
  ..#...#
  .......
  #...#..
  .......
  ..#...#

  .##..
  .##.#
  .....
  #.##.
  ..##.

  #.#.#
  .....
  #.#.#
  .....
  #.#.#

  #####
  #####
  #####
  #####
  #####
TEXT

def process(text)
  text.split("\n\n").map { it.split("\n") }
end

def count_squares(map)
  map.size.times.to_a.product(map[0].size.times.to_a).sum do |y, x|
    map[y][x] == '#' ? count_squares_for(map, x, y) : 0
  end
end

# Count how many squares have (x, y) as the upper left corner.
def count_squares_for(map, x, y)
  (x + 1).upto(map[y].length - 1).count do |x1|
    next unless map[y][x1] == '#'

    y1 = y + x1 - x
    y1 < map.length && map[y1][x] == '#' && map[y1][x1] == '#'
  end
end

process(EXAMPLE).each { green count_squares(it) }
p count_squares(process(File.read('03.txt')).flatten) # 303
