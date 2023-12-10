EXAMPLE = <<~TEXT
  seeds: 79 14 55 13

  seed-to-soil map:
  50 98 2
  52 50 48

  soil-to-fertilizer map:
  0 15 37
  37 52 2
  39 0 15

  fertilizer-to-water map:
  49 53 8
  0 11 42
  42 0 7
  57 7 4

  water-to-light map:
  88 18 7
  18 25 70

  light-to-temperature map:
  45 77 23
  81 45 19
  68 64 13

  temperature-to-humidity map:
  0 69 1
  1 0 69

  humidity-to-location map:
  60 56 37
  56 93 4
TEXT

def main(input)
  seeds = source = destination = nil
  @mappings = {}
  input.lines.each do |line|
    case line
    when /seeds: ([\d ]+)/
      seeds = $1.split.map(&:to_i)
    when /(\w+)-to-(\w+) map:/
      source, destination = $1, $2
      @mappings[source] = { destination: destination }
    when /(\d+) (\d+) (\d+)/
      destination_start, source_start, length = $1.to_i, $2.to_i, $3.to_i
      @mappings[source][source_start...(source_start + length)] =
        destination_start
    end
  end
  stuff = seeds.map { { category: 'seed', value: _1 } }
  while stuff.first[:category] != 'location'
    stuff.map! { |thing| map_from(thing[:category], thing[:value]) }
  end
  stuff.map { _1[:value] }.min
end

def map_from(category, value)
  from, to = @mappings[category].select { _1.is_a?(Range) && _1.cover?(value) }
                                .first
                                .to_a
  new_value = from ? value - from.begin + to : value
  { category: @mappings[category][:destination], value: new_value }
end

p main(EXAMPLE) # 35
p main(File.read('05.input')) # 403695602
