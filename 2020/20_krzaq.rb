DATA = File.read('20.txt').split("\n\n").map do |tile|
  name, *rest = tile.lines
  [name[/\d+/].to_i, rest.map { _1.strip.chars }]
end.to_h

MONSTER = <<~SEA_MONSTER
                    #
  #    ##    ##    ###
   #  #  #  #  #  #
SEA_MONSTER

MONSTER_IDX = MONSTER.lines.each_with_index.map do |l, y|
  xs = l.chars.each_with_index.filter_map { _2 if _1 == '#' }
  xs.zip([y] * xs.size)
end.flatten(1)

def main # rubocop:todo Metrics/MethodLength
  edge_map = DATA.keys.map do |tile|
    {
      "#{tile}-id" => make_edges(tile) { _1 },
      "#{tile}-r90" => make_edges(tile) { rot(_1) },

      "#{tile}-r180" => make_edges(tile) { rot(_1, 2) },
      "#{tile}-r270" => make_edges(tile) { rot(_1, 3) },
      "#{tile}-fh" => make_edges(tile) { flip_h(_1) },

      "#{tile}-fv" => make_edges(tile) { flip_v(_1) },

      "#{tile}-r90-fh" => make_edges(tile) { flip_h(rot(_1)) },
      "#{tile}-r90-fv" => make_edges(tile) { flip_v(rot(_1)) }
    }.to_a
  end.flatten(1)

  mapping = edge_map.map do |t, obj|
    r = edge_map.reject { |_, a| a[:tile] == obj[:tile] }
                .map { |ot, oobj| [ot, match_tiles(obj, oobj)] }
                .select(&:last)
                .map(&:reverse)
                .to_h
    [t, r]
  end
  mapping = mapping.reject { |_k, v| v.size < 2 }.to_h

  middle = mapping.select { |_, v| v.size == 4 }.max_by { |k, v| graph_size([k, v], mapping) }

  top_left = get_corner(middle, %i[left top], mapping)

  part1 = [top_left,
           get_corner(middle, %i[left down], mapping),
           get_corner(middle, %i[right top], mapping),
           get_corner(middle, %i[right down], mapping)].map(&:to_i).inject(:*)

  part2 = find_monsters(make_map(top_left, mapping)).min

  puts format('Part 1: %s', part1)
  puts format('Part 2: %s', part2)
end

def make_edges(tile)
  d = yield(DATA[tile].map(&:join))
  {
    tile: tile,
    top: d[0],
    down: d[-1],
    left: d.map(&:chars).transpose[0].join,
    right: d.map(&:chars).transpose[-1].join
  }
end

OPPOSITES = { top: :down, down: :top, left: :right, right: :left }

def match_tiles(a, b)
  OPPOSITES.keys.find { |key| a[key] == b[OPPOSITES[key]] }
end

def graph_size(tile, mapping)
  return 0 if tile[1].size < 4

  done = []
  todo = tile[1].map(&:last)
  until todo.empty?
    new_todo = todo.map { |t| mapping.fetch(t, []).map(&:last) }.flatten.uniq
    done = (done + todo).sort.uniq
    todo = new_todo - done
  end
  done.size
end

def get_corner(k, dirs, mapping)
  id = k[0]
  loop do
    _x, next_id, _y = follow([id, mapping[id]], dirs, mapping)
    break unless next_id

    id = next_id
  end
  id
end

def follow(k, dirs, mapping)
  dirs.map { [_1, k[1][_1], mapping[k[1][_1]]] }.select { _2 && _3 }.first
end

def make_map(top_left_corner, mapping)
  make_row = lambda do |left|
    ret = []
    loop do
      ret << get_part(left)
      left = mapping[left][:right] or break
    end
    ret
  end

  ret = []
  top = top_left_corner
  loop do
    ret << make_row[top]
    top = mapping[top][:down] or break
  end
  ret.map { |row| row.map { _1.map(&:chars).transpose }.flatten(1).transpose.map(&:join) }.flatten
end

def get_part(part)
  part =~ /(\d+)-(.+)/
  id, mut = $1, $2
  d = DATA[id.to_i].map(&:join)
  part = case mut
         when 'id' then d
         when 'r90' then rot(d)
         when 'r180' then rot(d, 2)
         when 'r270' then rot(d, 3)
         when 'fv' then flip_v(d)
         when 'fh' then flip_h(d)
         when 'r90-fh' then flip_h(rot(d))
         when 'r90-fv' then flip_v(rot(d))
         else raise('wtf')
         end
  part[1...-1].map { _1[1...-1] }
end

def find_monsters(img)
  [
    -> { img },
    -> { rot(img) },
    -> { rot(img, 2) },
    -> { rot(img, 3) },
    -> { flip_h(img) },
    -> { flip_v(img) },
    -> { flip_h(rot(img, 1)) },
    -> { flip_v(rot(img, 1)) }
  ].map { |f| find_monsters_impl(f[]).join.count('#') }
end

def flip_h(img)
  img.map(&:reverse)
end

def flip_v(img)
  img.reverse.map(&:dup)
end

def find_monsters_impl(img)
  (0...img.size - 2).each do |y|
    (0...img[y].size - 19).each do |x|
      MONSTER_IDX.map { |dx, dy| img[y + dy][x + dx] }.all? { _1 == '#' } or next
      MONSTER_IDX.each { |dx, dy| img[y + dy][x + dx] = 'O' }
    end
  end
  img
end

def rot(img, n = 1)
  if n == 1
    img.map(&:chars).transpose.map { _1.join.reverse }
  else
    rot(rot(img), (n - 1) % 4)
  end
end

main
