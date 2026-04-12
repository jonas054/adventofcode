require '../debugging'

MINI_EXAMPLE = <<~TEXT
  0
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
  next_list= nil
  input.split.each do |code|
    warning code.inspect
    first = turn(code, NUMERIC_KEYPAD_MAP)
    green first
    next_list = first
    levels.times do
      next_list = []
      first.each do |alternatives|
        # FIX: next_list byggs på med alla alternativ
        alternatives.each { next_list += turn(_1, DIRECTION_KEYPAD_MAP) }
      end
    end
  end
  next_list
end

def turn(code, keypad_map)
  info "turn(#{code}, #{keypad_map})"
  result = "A#{code}".chars.each_cons(2).map do |from, to|
    info from => to
    all_shortest_paths(from, to, keypad_map).map { _1 + 'A' }
  end
  warning "turn(#{code}, #{keypad_map}) => #{result}"
  result
end

def all_shortest_paths(from, to, keypad_map = NUMERIC_KEYPAD_MAP, passed = from)
  return [''] if from == to

  ways = keypad_map[from]
  direct = ways[to]
  return [direct] if direct

  result = ways.reject { passed.include?(_1) }.map do |key, direction|
    all_shortest_paths(key, to, keypad_map, key + passed).map { direction + _1 }
  end.flatten
  min_length = result.map(&:length).min
  result.reject { _1.length > min_length }.sort
end

def validate(result, expected)
  info "validate(#{result}, #{expected})"
  result.each do |segment|
    length = segment[0].length
    if segment.none? { expected[0, length] == _1 }
      raise "Could not match #{expected[0, length].inspect} against any of #{segment}"
    end
    green expected[0, length]
    expected = expected[length..]
  end
  if expected.empty?
    puts "valid"
  else
    info "valid, remaining: #{expected}"
  end
end

assert_equal %w[>], all_shortest_paths('0', 'A')
assert_equal %w[>>v  >v>], all_shortest_paths('1', 'A')
assert_equal %w[>v  v>], all_shortest_paths('2', 'A')
assert_equal %w[v], all_shortest_paths('3', 'A')
assert_equal %w[v], all_shortest_paths('3', 'A')
assert_equal %w[>>vv >v>v >vv> v>>v v>v>], all_shortest_paths('4', 'A')

# validate(main('0', 0), '<A')
# validate(main('02', 0), '<A^A')
# validate(main('029', 0), '<A^A>^^A')
# validate(main('029A', 0), '<A^A>^^AvvvA')
# validate(main(MINI_EXAMPLE, 0), '<A^A>^^AvvvA')
# validate(main('0', 1), 'v<<A>>^A')
# validate(main('02', 1), 'v<<A>>^A<A>A')
validate(main('029', 1), 'v<<A>>^A<A>AvA<^AA>A')
# validate(main(MINI_EXAMPLE, 1), 'v<<A>>^A<A>AvA<^AA>A<vAAA>^A')
puts 'ok'

# +---+---+---+
# | 7 | 8 | 9 |
# +---+---+---+
# | 4 | 5 | 6 |
# +---+---+---+
# | 1 | 2 | 3 |
# +---+---+---+
#     | 0 | A |
#     +---+---+

#     +---+---+
#     | ^ | A |
# +---+---+---+
# | < | v | > |
# +---+---+---+

# v<<A >>^A <A >A vA <^A A >A <vA A A >^A
#    <       ^     >   ^ ^      v v v
#         0     2           9           A
