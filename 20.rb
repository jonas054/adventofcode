input = <<~INPUT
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

# input = File.read('20.txt')

def transformations(rows)
  {
    '0' => rows,
    'flip_left' => rows.transpose,
    'right' => rows.transpose.map(&:reverse),
    'flip_180' => rows.transpose.map(&:reverse).transpose,
    'flip' => rows.map(&:reverse),
    'left' => rows.map(&:reverse).transpose,
    'flip_right' => rows.map(&:reverse).transpose.map(&:reverse),
    '180' => rows.map(&:reverse).transpose.map(&:reverse).transpose
  }
end

@done_combinations = []
@done_products = []

def validate(middle:, sides:, corners:)
  transformations(@tiles[middle]).each do |_key, middle_tile| # rubocop:todo Metrics/BlockLength
    catch :not_found do
      top_tile_id, top_tile = matching_tile(sides) { |t| bottom(t) == top(middle_tile) }
      bottom_tile_id, bottom_tile = matching_tile(sides) { |t| top(t) == bottom(middle_tile) }
      left_tile_id, left_tile = matching_tile(sides) { |t| right(t) == left(middle_tile) }
      right_tile_id, right_tile = matching_tile(sides) { |t| left(t) == right(middle_tile) }
      top_left_id, top_left =
        matching_tile(corners) { |t| bottom(t) == top(left_tile) && right(t) == left(top_tile) }
      top_right_id, top_right =
        matching_tile(corners) { |t| bottom(t) == top(right_tile) && left(t) == right(top_tile) }
      bottom_left_id, bottom_left =
        matching_tile(corners) { |t| top(t) == bottom(left_tile) && right(t) == left(bottom_tile) }
      bottom_right_id, bottom_right =
        matching_tile(corners) { |t| top(t) == bottom(right_tile) && left(t) == right(bottom_tile) }

      valid_corners = [top_left_id, top_right_id, bottom_left_id, bottom_right_id].compact
      next if valid_corners.size != 4

      product = valid_corners.reduce(:*)
      next if @done_products.include?(product)

      output_three top_left, top_tile, top_right
      output_three left_tile, middle_tile, right_tile
      output_three bottom_left, bottom_tile, bottom_right

      green valid_corners
      debug product
      @done_products << product
      @done_combinations << [top_left_id, top_tile_id, top_right_id,
                             left_tile_id, middle, right_tile_id,
                             bottom_left_id, bottom_tile_id, bottom_right_id]
    end
  end
end

def output_three(a, b, c)
  a.size.times do |ix|
    puts [a, b, c].map { |t| # rubocop:todo Style/RedundantArgument
      if ix == 0 || ix == a.size - 1
        Rainbow(t[ix].join).yellow
      else
        [Rainbow(t[ix][0]).yellow, *t[ix][1..-2], Rainbow(t[ix][-1]).yellow].join
      end
    }.join('')
  end
end

def matching_tile(possible_ids)
  result = possible_ids.map do |id|
    [id, transformations(@tiles[id]).find { |_, transform| yield(transform) }]
  end

  result.reject! { |r| r.last.nil? }
  throw :not_found if result.empty?
  raise "Size #{result.size}" unless result.size < 2

  [result.first.first, result.first.last.last]
end

def top(tile)
  tile.first.join
end

def bottom(tile)
  tile.last.join
end

def left(tile)
  top(tile.transpose.map(&:reverse))
end

def right(tile)
  top(tile.map(&:reverse).transpose).reverse
end

def main(input)
  parse(input)

  edges = []
  @tiles.each do |id, rows|
    transformations(rows).each_value { |transform| edges << [transform.first, id] }
  end

  neighbors = Hash.new([])
  edges.sort.each_cons(2) do |a, b|
    if a.first == b.first
      neighbors[a[1]] += [b[1]] unless neighbors[a[1]].include?(b[1])
      neighbors[b[1]] += [a[1]] unless neighbors[b[1]].include?(a[1])
    end
  end

  raise if neighbors.select { |_id, list| list.length > 4 }.any?

  possible_middles = neighbors.select { |_id, list| list.length >= 4 }.map(&:first).sort
  possible_middles.each do |middle|
    sides = neighbors[middle]
    corners = sides.repeated_combination(2)
                   .map { |a, b| a == b ? [] : neighbors[a] & neighbors[b] - [middle] - sides }
                   .flatten
                   .uniq
    next unless corners.size == 4

    # raise '!!!!!' if corners.all? { |c| neighbors[c].size == 2 }

    validate(middle: middle, sides: sides, corners: corners)
  end
  pp @done_combinations.sort
  green 'done'
end

def parse(input)
  @tiles = {}
  current = nil
  input.lines.each do |line|
    case line
    when /Tile (\d+):/
      current = $1.to_i
      @tiles[current] = []
    when /[.#]+/
      @tiles[current] << $&.chars
    end
  end
end

main(input)
