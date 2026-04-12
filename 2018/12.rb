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

leftmost_number = 0
20.times do |row|
  until state.start_with?('....')
    state = ".#{state}"
    leftmost_number -= 1
  end
  state = "#{state}." until state.end_with?('....')
  printf "%2d: %s\n", row, state
  next_state = '.' * state.length
  state.chars.each_index do |ix|
    window = state[ix - 2, 5]
    next_state[ix] = '#' if window.length == 5 && rules[window] == '#'
  end
  state = next_state
  while state.start_with?('.....')
    state = state[1..-1]
    leftmost_number += 1
  end
end
printf "20: %s\n", state

debug state.chars.each_with_index.map { |pot, ix| pot == '#' ? leftmost_number + ix : 0 }.sum
