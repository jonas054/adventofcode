EXAMPLE = <<~TEXT.freeze
  Valve AA has flow rate=0; tunnels lead to valves DD, II, BB
  Valve BB has flow rate=13; tunnels lead to valves CC, AA
  Valve CC has flow rate=2; tunnels lead to valves DD, BB
  Valve DD has flow rate=20; tunnels lead to valves CC, AA, EE
  Valve EE has flow rate=3; tunnels lead to valves FF, DD
  Valve FF has flow rate=0; tunnels lead to valves EE, GG
  Valve GG has flow rate=0; tunnels lead to valves FF, HH
  Valve HH has flow rate=22; tunnel leads to valve GG
  Valve II has flow rate=0; tunnels lead to valves AA, JJ
  Valve JJ has flow rate=21; tunnel leads to valve II
TEXT

REGEXP = /Valve (\w+) has flow rate=(\d+); tunnels? leads? to valves? ([\w, ]+)/

def main(input)
  parse(input.lines)
  @nr_of_working_valves = @rates.select { _2 > 0 }.size

  p released_pressure(['AA'], {}, 30)
end

def parse(lines)
  @map = {}
  @rates = {}
  lines.each do |line|
    raise line unless line =~ REGEXP

    from, rate, to = $1, $2.to_i, $3.split(', ')
    @map[from] = to
    @rates[from] = rate
  end
end

def released_pressure(visited, open_valves, minutes_left)
  if minutes_left < 2 || open_valves.size == @nr_of_working_valves
    return open_valves.values.sum
  end

  current = visited.last
  candidates = [0]
  if @rates[current] > 0 && !open_valves.key?(current)
    m = minutes_left - 1
    candidates << released_pressure([current],
                                    open_valves.merge(current => @rates[current] * m),
                                    m)
  end
  candidates += (@map[current] - visited).map do |destination|
    released_pressure(visited + [destination], open_valves, minutes_left - 1)
  end
  candidates.max
end

main(EXAMPLE) # 1651
main(File.read('16.input')) # 1915
