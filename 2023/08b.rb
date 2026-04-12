EXAMPLE = <<~TEXT
  LR

  11A = (11B, XXX)
  11B = (XXX, 11Z)
  11Z = (11B, XXX)
  22A = (22B, XXX)
  22B = (22C, 22C)
  22C = (22Z, 22Z)
  22Z = (22B, 22B)
  XXX = (XXX, XXX)
TEXT

def main(input) # rubocop:disable Metrics/MethodLength, Metrics/AbcSize
  map = {}
  path = nil
  input.lines.each do |line|
    case line.chomp.strip
    when /^[LR]+$/
      path = $&
    when /(\w+) = \((\w+), (\w+)\)/
      map[$1] = { 'L' => $2, 'R' => $3 }
    when ''
      nil
    else
      raise line.inspect
    end
  end
  intervals = run(path, map)

  step = intervals.max
  ix = step
  best = 0
  until intervals.all? { ix % _1 == 0 }
    count = intervals.count { ix % _1 == 0 }
    best = count if count > best
    ix += step
  end
  ix
end

# Runs the path.
def run(path, map) # rubocop:disable Metrics/MethodLength, Metrics/AbcSize
  spots = map.keys.select { _1.end_with?('A') }
  history = [spots.dup]
  intervals = [nil] * spots.length
  ix = 0
  until spots.all? { _1.end_with?('Z') }
    spots = spots.map { map[_1][path[ix % path.length]] }
    ix += 1
    spots.each_with_index do |s, i|
      next unless s.end_with?('Z')

      index = history.index { |row| row[i] == s }
      next unless index && !intervals[i]

      intervals[i] = ix - index
      return intervals if intervals.all?
    end
    history << spots
  end
  raise
end

p main(EXAMPLE) # 6
# p main(File.read('08.input')) # 17099847107071
