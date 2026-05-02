# input = <<~INPUT
#   initial state: #..#.#..##......###...###

#   ...## => #
#   ..#.. => #
#   .#... => #
#   .#.#. => #
#   .#.## => #
#   .##.. => #
#   .#### => #
#   #.#.# => #
#   #.### => #
#   ##.#. => #
#   ##.## => #
#   ###.. => #
#   ###.# => #
#   ####. => #
# INPUT

input = File.read('12.txt')

rules = {}
state = nil

input.lines.each do |line|
  case line
  when /initial state: ([.#]+)/ then state = $1
  when /([.#]+) => #/ then rules[$1] = '#'
  end
end

def sum(state, leftmost_number)
  state.chars.each_with_index.map do |pot, ix|
    pot == '#' ? leftmost_number + ix : 0
  end.sum
end

leftmost_number = 0
50_000_000_000.times do |row|
  until state.start_with?('....')
    state = ".#{state}"
    leftmost_number -= 1
  end
  state = "#{state}." until state.end_with?('....')
  printf "%2d: [%4d] (count: %d) (ix: %d) %d => %d\n",
         row, leftmost_number - row,
         state.chars.count('#'),
         state.index('#'), sum(state, leftmost_number),
         ((row - 100)...(row + 94)).sum
  next_state = '.' * state.length
  state.chars.each_index do |ix|
    window = state[ix - 2, 5]
    next_state[ix] = '#' if window.length == 5 && rules[window] == '#'
  end
  state = next_state
  while state.start_with?('.....')
    state = state[1..]
    leftmost_number += 1
  end
end
printf "20: %s\n", state

debug sum(state, leftmost_number)
