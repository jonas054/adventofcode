require './16a'

def main(input)
  parse(input.lines)
  @working_valves = @rates.select { _2 > 0 }.keys
  @best_so_far = 0

  p released_pressure(['AA'], ['AA'], {}, 26)
end

def released_pressure(visited_by_human, visited_by_elephant, open_valves, minutes_left)
  m = minutes_left - 1
  if m < 1
    sum = open_valves.values.sum
    @best_so_far = sum if sum > @best_so_far
    return sum
  end

  current_human = visited_by_human.last
  current_elephant = visited_by_elephant.last
  candidates = [0]
  all_alternatives = alternatives(current_human, visited_by_human, open_valves)
                     .product(alternatives(current_elephant,
                                           visited_by_elephant,
                                           open_valves))
  return open_valves.values.sum if all_alternatives.empty?

  all_alternatives.each do |human_action, elephant_action|
    if human_action == :open && elephant_action == :open
      next if current_human == current_elephant

      candidates << released_pressure([current_human], [current_elephant],
                                      open_valves.merge(
                                        current_human => @rates[current_human] * m,
                                        current_elephant => @rates[current_elephant] * m
                                      ),
                                      m)
    elsif human_action == :open
      candidates << released_pressure([current_human],
                                      visited_by_elephant + [elephant_action],
                                      open_valves.merge(
                                        current_human => @rates[current_human] * m
                                      ),
                                      m)
    elsif elephant_action == :open
      candidates << released_pressure(visited_by_human + [human_action],
                                      [current_elephant],
                                      open_valves.merge(
                                        current_elephant => @rates[current_elephant] * m
                                      ),
                                      m)
    else
      candidates << released_pressure(visited_by_human + [human_action],
                                      visited_by_elephant + [elephant_action],
                                      open_valves,
                                      m)
    end
  end
  candidates.max
end

def alternatives(current_pos, visited, open_valves)
  alt = @map[current_pos] - visited
  @rates[current_pos] > 0 && !open_valves.key?(current_pos) ? alt + [:open] : alt
end

main(EXAMPLE) # 1707
# main(File.read('16.input'))
