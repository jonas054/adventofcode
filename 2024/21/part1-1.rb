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

# +---+---+---+
# | 7 | 8 | 9 |
# +---+---+---+
# | 4 | 5 | 6 |
# +---+---+---+
# | 1 | 2 | 3 |
# +---+---+---+
#     | 0 | A |
#     +---+---+

NUMERIC_KEYPAD_MAP = {
  'A' => {'3' => '^',             '0' => '<'},
  '0' => {'2' => '^',                         'A' => '>'},
  '1' => {'4' => '^',                         '2' => '>'},
  '2' => {'5' => '^', '0' => 'v', '1' => '<', '3' => '>'},
  '3' => {'6' => '^', 'A' => 'v', '2' => '<'},
  '4' => {'7' => '^', '1' => 'v',             '5' => '>'},
  '5' => {'8' => '^', '2' => 'v', '4' => '<', '6' => '>'},
  '6' => {'9' => '^', '3' => 'v', '5' => '<'},
  '7' => {            '4' => 'v',             '8' => '>'},
  '8' => {            '5' => 'v', '7' => '<', '9' => '>'},
  '9' => {            '6' => 'v', '8' => '<'},
}

#     +---+---+
#     | ^ | A |
# +---+---+---+
# | < | v | > |
# +---+---+---+

DIRECTION_KEYPAD_MAP = {
  'A' => {'>' => 'v', '^' => '<'},
  '^' => {'v' => 'v',             'A' => '>'},
  '<' => {                        'v' => '>'},
  'v' => {'^' => '^', '<' => '<', '>' => '>'},
  '>' => {'A' => '^', 'v' => '<'},
}

def main(input, levels)
  input.split.map do |code|
    paths = press_keypad(code, NUMERIC_KEYPAD_MAP)
    levels.times do |i|
      paths = shortest(paths.map { press_keypad(_1, DIRECTION_KEYPAD_MAP) }.flatten).uniq
    end
    paths
  end
end

def press_keypad(keys, keypad_map)
  paths = (['A'] + keys.chars).each_cons(2).map do |from, to|
    shortest(all_paths(from, to, [from], [], keypad_map)).map { _1 + 'A' }
  end
  combinations(paths, '').flatten
end

def combinations(paths, accumulator)
  paths.first&.map { combinations(paths[1..],  accumulator + _1) } || accumulator
end

def shortest(all)
  min_length = all.map(&:length).min
  all.select { _1.length == min_length}
end

def all_paths(from, to, passed, pressed, keypad_map)
  info "#{from} -> #{to} #{passed}"
  possible = keypad_map[from].reject { passed.include?(_1) }
  debug possible
  if possible.key?(to)
    warning pressed
    return [possible[to]]
  end

  result = possible.map do |step, dir|
    all_paths(step, to, passed + [step], pressed + [dir], keypad_map).map { dir + _1 }
  end
  info "=> #{result}"
  result.flatten
end

# @debugging = false

pp all_paths('2', 'A', ['2'], [], NUMERIC_KEYPAD_MAP)

#p main(MINI_EXAMPLE, 0).map(&:sort) == [['<A^A>^^AvvvA', '<A^A^>^AvvvA', '<A^A^^>AvvvA']].map(&:sort)
# pp main(MINI_EXAMPLE, 2).flatten.map(&:length).uniq
green 'ok'
