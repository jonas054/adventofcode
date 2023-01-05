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
  @working_valves = @rates.select { _2 > 0 }.keys
  @best_so_far = 0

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
  m = minutes_left - 1
  if m < 1 || max_reachable_pressure(open_valves, m) <= @best_so_far
    sum = open_valves.values.sum
    @best_so_far = sum if sum > @best_so_far
    return sum
  end

  current = visited.last
  candidates = [0]
  if @rates[current] > 0 && !open_valves.key?(current)
    candidates << released_pressure([current],
                                    open_valves.merge(current => @rates[current] * m),
                                    m)
  end
  candidates += (@map[current] - visited).map do |destination|
    released_pressure(visited + [destination], open_valves, m)
  end
  candidates.max
end

def max_reachable_pressure(open_valves, minutes_left)
  (@working_valves - open_valves.keys).map { @rates[_1] }.sum * minutes_left +
    open_valves.values.sum
end

if $PROGRAM_NAME == __FILE__
  main(EXAMPLE) # 1651
  main(File.read('16.input')) # 1915
end
