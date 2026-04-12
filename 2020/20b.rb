require 'set'

input1 = <<~INPUT
  Tile 2311:
  ..##.#..#.
  ##..#.....
  #...##..#.
  ####.#...#
  ##.##.###.
  ##...#.###
  .#.#.#..##
  ..#....#..
  ###...#.#.
  ..###..###

  Tile 1951:
  #.##...##.
  #.####...#
  .....#..##
  #...######
  .##.#....#
  .###.#####
  ###.##.##.
  .###....#.
  ..#.#..#.#
  #...##.#..

  Tile 1171:
  ####...##.
  #..##.#..#
  ##.#..#.#.
  .###.####.
  ..###.####
  .##....##.
  .#...####.
  #.##.####.
  ####..#...
  .....##...

  Tile 1427:
  ###.##.#..
  .#..#.##..
  .#.##.#..#
  #.#.#.##.#
  ....#...##
  ...##..##.
  ...#.#####
  .#.####.#.
  ..#..###.#
  ..##.#..#.

  Tile 1489:
  ##.#.#....
  ..##...#..
  .##..##...
  ..#...#...
  #####...#.
  #..#.#.#.#
  ...#.#.#..
  ##.#...##.
  ..##.##.##
  ###.##.#..

  Tile 2473:
  #....####.
  #..#.##...
  #.##..#...
  ######.#.#
  .#...#.#.#
  .#########
  .###.#..#.
  ########.#
  ##...##.#.
  ..###.#.#.

  Tile 2971:
  ..#.#....#
  #...###...
  #.#.###...
  ##.##..#..
  .#####..##
  .#..####.#
  #..#.#..#.
  ..####.###
  ..#.#.###.
  ...#.#.#.#

  Tile 2729:
  ...#.#.#.#
  ####.#....
  ..#.#.....
  ....#..#.#
  .##..##.#.
  .#.####...
  ####.#.#..
  ##.####...
  ##..#.##..
  #.##...##.

  Tile 3079:
  #.#.#####.
  .#..######
  ..#.......
  ######....
  ####.#..#.
  .#...#.##.
  #.#####.##
  ..#.###...
  ..#.......
  ..#.###...
INPUT

input2 = File.read('20.txt')

p input1.size, input2.size

def main(input)
  tiles = parse(input)

  neighbors = Hash.new { Set.new }
  edges(tiles).sort
              .each_cons(2)
              .select { |a, b| a.first == b.first }
              .map { |x, y| [x[1], y[1]] }
              .each do |a, b|
    neighbors[a] += [b]
    neighbors[b] += [a]
  end

  pp(neighbors: neighbors)
  surrounded = neighbors.select { |_id, list| list.length == 4 }.sort
  pp(surrounded: surrounded)
  corners = neighbors.select { |_id, list| list.length == 2 }
  middles = corners.values
                   .map(&:to_a).flatten.sort
                   .map { |id| neighbors[id].to_a - corners.keys }.flatten.sort.uniq
  pp(corners: corners.keys, sides: corners, middles: middles)
  pp(middles.map { |id| [id, neighbors[id]] }.select { |_id, set| set.size == 4 })
  info(surrounded.map(&:first) & middles)
  debug(corners.keys.reduce(:*))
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

def edges(tiles)
  edges = []
  tiles.each do |id, rows|
    transformations(rows).each_value { |transform| edges << [transform.first, id] }
  end
  edges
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

main(input2)
