EXAMPLE = <<~TEXT
  Time:      7  15   30
  Distance:  9  40  200
TEXT

def parse(input)
  data = {}
  input.lines.each do |line|
    data[$1] = (yield $2).map(&:to_i) if line =~ /(Time|Distance): +([\d ]+)/
  end
  [data['Time'], data['Distance']]
end

def run(input)
  times, distances = parse(input) { yield _1 }
  result = times.map.with_index do |max_time, ix|
    (1...max_time).count { _1 * (max_time - _1) > distances[ix] }
  end
  result.reduce(:*)
end
