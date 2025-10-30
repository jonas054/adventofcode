require '../debugging'

MINI_EXAMPLE = <<~TEXT
  029A
TEXT

EXAMPLE = <<~TEXT
  029A
  980A
  179A
  456A
  379A
TEXT

PUZZLE_INPUT = <<~TEXT
  413A
  480A
  682A
  879A
  083A
TEXT

def main(input)
  input.split.map { |code| press_numeric_keypad(code.chars) }
end

NUMERIC = <<~TEXT
  789
  456
  123
   0A
TEXT

# +---+---+---+
# | 7 | 8 | 9 |
# +---+---+---+
# | 4 | 5 | 6 |
# +---+---+---+
# | 1 | 2 | 3 |
# +---+---+---+
#     | 0 | A |
#     +---+---+

MAP = {
  'A' => ['3', nil, '0', nil], # N, S, W, E
  '0' => ['2', nil, nil, 'A'],
  '1' => ['4', nil, nil, '2'],
  '2' => ['5', '0', '1', '3'],
  '3' => ['6', 'A', '2', nil],
  '4' => ['7', '1', nil, '5'],
  '5' => ['8', '2', '4', '6'],
  '6' => ['9', '3', '5', nil],
  '7' => [nil, '4', nil, '8'],
  '8' => [nil, '5', '7', '9'],
  '9' => [nil, '6', '8', nil],
}

def press_numeric_keypad(keys)
  # green "press_numeric_keypad(#{keys})"
  current = 'A'
  paths = []
  keys.each do |key|
    paths << shortest_paths(current, key).map { _1 + 'A' }
    current = key
  end
  combinations(paths).flatten.uniq
end

def combinations(paths, accumulator = '')
  # green "combinations(#{paths}, #{accumulator})"
  head = paths.first
  if head
    head.map { combinations(paths[1..],  accumulator + _1) }
  else
    accumulator
  end
end

STOP = ['x']

def shortest_paths(from, to)
  all = all_paths(from, to, [from])
  min_length = all.map(&:length).min
  all.select { _1.length == min_length}
end

def all_paths(from, to, passed)
  # green "all_paths(#{from.inspect}, #{to.inspect}, #{passed})"
  return STOP if passed.include?(to)
  return 'A' if from == to

  possible = MAP[from]
  result = if possible.include?(to)
             [direction(possible.index(to))]
           else
             paths = possible.each_with_index.map do |step, ix|
               if !step || passed.include?(step)
                 STOP
               else
                 all_paths(step, to, passed + [step]).map { direction(ix) + _1 }
               end
             end
             # debug paths
             paths.reject { _1.flatten.include?(STOP.first) }
           end.flatten
  # green "=> #{result.inspect}"
  result
end

def direction(key)
  '^v<>'[key]
end

green main(MINI_EXAMPLE).map(&:sort) == [['<A^A>^^AvvvA', '<A^A^>^AvvvA', '<A^A^^>AvvvA']].map(&:sort)
pp main(EXAMPLE)
