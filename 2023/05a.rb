require './05'

def main(input)
  seeds = parse(input)
  stuff = seeds.map { { category: 'seed', value: _1 } }
  while stuff.first[:category] != 'location'
    stuff.map! { |thing| map_from(thing[:category], thing[:value]) }
  end
  stuff.map { _1[:value] }.min
end

def parse(input)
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
  seeds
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
