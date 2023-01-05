require './16a'

def main(input)
  parse(input.lines)
  @working_valves = @rates.select { _2 > 0 }.keys
  @best_so_far = 0

  p released_pressure(['AA'], ['AA'], {}, 26)
end

def released_pressure(visited_by_human, visited_by_elephant, open_valves, minutes_left)
  m = minutes_left - 1
  if m < 1 || max_reachable_pressure(open_valves, m) <= @best_so_far
    sum = open_valves.values.sum
    @best_so_far = sum if sum > @best_so_far
    return sum
  end

  current_human = visited_by_human.last
  current_elephant = visited_by_elephant.last
  all_alternatives = alternatives(current_human, visited_by_human, open_valves)
                     .product(alternatives(current_elephant,
                                           visited_by_elephant,
                                           open_valves))
                     .reject do |human_action, elephant_action|
    # Human and elephant can't open the same valve.
    human_action == :open && elephant_action == :open && current_human == current_elephant
  end
  return open_valves.values.sum if all_alternatives.empty?

  all_alternatives.map do |human_action, elephant_action|
    if human_action == :open && elephant_action == :open
      released_pressure([current_human], [current_elephant],
                        open_more(open_valves, m, [current_human, current_elephant]), m)
    elsif human_action == :open
      released_pressure([current_human], visited_by_elephant + [elephant_action],
                        open_more(open_valves, m, [current_human]), m)
    elsif elephant_action == :open
      released_pressure(visited_by_human + [human_action], [current_elephant],
                        open_more(open_valves, m, [current_elephant]), m)
    else
      released_pressure(visited_by_human + [human_action],
                        visited_by_elephant + [elephant_action], open_valves, m)
    end
  end.max
end

def open_more(open_valves, minutes_left, current)
  current.each { open_valves = open_valves.merge(_1 => @rates[_1] * minutes_left) }
  open_valves
end

def alternatives(current_pos, visited, open_valves)
  alt = @map[current_pos] - visited
  @rates[current_pos] > 0 && !open_valves.key?(current_pos) ? [:open] + alt : alt
end

def max_reachable_pressure(open_valves, minutes_left)
  # Consider that it takes two minutes to move to a new valve and then open it
  # (hence the division with 2), except that both actors could currently be in
  # a spot where there is a valve to open (hence the addition of 2).
  (@working_valves - open_valves.keys).map { @rates[_1] }.sum * (minutes_left + 2) / 2 +
    open_valves.values.sum
end

main(EXAMPLE) # 1707
main(File.read('16.input')) # 2772
