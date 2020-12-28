require 'set'

# input = <<~INPUT
#   Tile 2311:
#   ..##.#..#.
#   ##..#.....
#   #...##..#.
#   ####.#...#
#   ##.##.###.
#   ##...#.###
#   .#.#.#..##
#   ..#....#..
#   ###...#.#.
#   ..###..###

#   Tile 1951:
#   #.##...##.
#   #.####...#
#   .....#..##
#   #...######
#   .##.#....#
#   .###.#####
#   ###.##.##.
#   .###....#.
#   ..#.#..#.#
#   #...##.#..

#   Tile 1171:
#   ####...##.
#   #..##.#..#
#   ##.#..#.#.
#   .###.####.
#   ..###.####
#   .##....##.
#   .#...####.
#   #.##.####.
#   ####..#...
#   .....##...

#   Tile 1427:
#   ###.##.#..
#   .#..#.##..
#   .#.##.#..#
#   #.#.#.##.#
#   ....#...##
#   ...##..##.
#   ...#.#####
#   .#.####.#.
#   ..#..###.#
#   ..##.#..#.

#   Tile 1489:
#   ##.#.#....
#   ..##...#..
#   .##..##...
#   ..#...#...
#   #####...#.
#   #..#.#.#.#
#   ...#.#.#..
#   ##.#...##.
#   ..##.##.##
#   ###.##.#..

#   Tile 2473:
#   #....####.
#   #..#.##...
#   #.##..#...
#   ######.#.#
#   .#...#.#.#
#   .#########
#   .###.#..#.
#   ########.#
#   ##...##.#.
#   ..###.#.#.

#   Tile 2971:
#   ..#.#....#
#   #...###...
#   #.#.###...
#   ##.##..#..
#   .#####..##
#   .#..####.#
#   #..#.#..#.
#   ..####.###
#   ..#.#.###.
#   ...#.#.#.#

#   Tile 2729:
#   ...#.#.#.#
#   ####.#....
#   ..#.#.....
#   ....#..#.#
#   .##..##.#.
#   .#.####...
#   ####.#.#..
#   ##.####...
#   ##..#.##..
#   #.##...##.

#   Tile 3079:
#   #.#.#####.
#   .#..######
#   ..#.......
#   ######....
#   ####.#..#.
#   .#...#.##.
#   #.#####.##
#   ..#.###...
#   ..#.......
#   ..#.###...
# INPUT

input = File.read('20.txt')

def main(input)
  tiles = parse(input)

  edges = []
  tiles.each do |id, rows|
    transformations(rows).each_value { |transform| edges << [transform.first, id] }
  end

  neighbors = Hash.new { Set.new }
  edges.sort
       .each_cons(2)
       .select { |a, b| a.first == b.first }
       .map { |x, y| [x[1], y[1]] }
       .each do |a, b|
    neighbors[a] += [b]
    neighbors[b] += [a]
  end

  # 18449208814679
  debug neighbors.select { |_key, list| list.length == 2 }.keys.reduce(:*)
end

def parse(input)
  tiles = {}
  current_id = nil
  input.lines.each do |line|
    case line
    when /Tile (\d+):/
      current_id = $1.to_i
      tiles[current_id] = []
    when /[.#]+/
      tiles[current_id] << $&.chars
    end
  end
  tiles
end

def transformations(rows)
  {
    '0' => rows,
    'left' => left(rows),
    '180' => left(left(rows)),
    'right' => flip(rows.transpose),
    'flip' => flip(rows),
    'flip_left' => rows.transpose,
    'flip_180' => left(rows.transpose),
    'flip_right' => flip(left(rows))
  }
end

def left(rows)
  flip(rows).transpose
end

def flip(rows)
  rows.map(&:reverse)
end

main(input)
