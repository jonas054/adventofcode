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

class Range
  def intersection(other)
    return nil if max < other.begin || other.max < self.begin

    [self.begin, other.begin].max...([max, other.max].min + 1)
  end

  def deduct(others)
    result = []
    others.each do |other|
      if other.begin == self.begin && other.end < self.end
        result << (other.end...self.end)
      elsif other.end == self.end && other.begin > self.begin
        result << (self.begin...other.end)
      elsif other.end < self.end && other.begin > self.begin
        result << (self.begin...other.begin) << (other.end...self.end)
      else
        raise "#{self}.deduct(#{other})"
      end
    end
    result
  end
end

assert_equal [5...10], (1...10).deduct([1...5])

def main(input)
  seeds = parse(input)
  category = 'seed'
  stuff = seeds
  category, stuff = map_from(category, stuff) while category != 'location'
  stuff.map(&:min).min
end

def parse(input)
  seeds = source = nil
  @mappings = {}
  input.lines.each do |line|
    case line
    when /seeds: ([\d ]+)/
      seeds = $1.split
                .map(&:to_i)
                .each_with_index
                .group_by { _2 / 2 }
                .values
                .map { _1.map(&:first) }
                .map { (_1...(_1 + _2)) }
                .flatten
    when /(\w+)-to-(\w+) map:/
      source, destination = $1, $2
      @mappings[source] = { destination: destination }
    when /(\d+) (\d+) (\d+)/
      destination_start, source_start, length = $1.to_i, $2.to_i, $3.to_i
      @mappings[source][source_start...(source_start + length)] =
        destination_start - source_start
    end
  end
  seeds
end

def map_from(category, values)
  mapping = @mappings[category]
  green category: category, values: values, mapping: mapping
  new_values = {}
  values.each do |value|
    matching_mapping =
      mapping.select { _1.is_a?(Range) && _1.intersection(value) }
             .to_h { [_1.intersection(value), _2] }
    debug value => matching_mapping unless matching_mapping.empty?
    new_values.merge!(matching_mapping)
  end
  new_values = fix_table(values, new_values)
  warning new_values
  ranges = merge(new_values.map { (_1.begin + _2)...(_1.end + _2) }.sort_by(&:min))
  info ranges
  [mapping[:destination], ranges]
end

def merge(ranges)
  result = [ranges.first]
  ranges[1..].each do |range|
    if range.begin <= result.last.end
      result[-1] = result.last.begin...[range.end, result.last.end].max
    else
      result << range
    end
  end
  result
end

def fix_table(values, table)
  result = table.dup
  values.each do |range|
    next if table.key?(range)

    intersectors = table.keys.select { _1.intersection(range) }
    if intersectors.empty?
      result[range] = 0
    else
      range.deduct(intersectors).each do |r|
        result[r] ||= 0 unless covered?(range, table.keys)
      end
    end
  end
  result
end

def covered?(range, keys)
  merge(keys.sort_by(&:min)).any? { _1.cover?(range) }
end

ex_table = { 46...50 => 36, 54...63 => 36, 74...77 => 4, 77...88 => -32 }
assert_equal(ex_table, fix_table([46...50, 54...63, 74...88], ex_table))

# @debugging = false
parse(EXAMPLE)
stuff = ['seed', [79...93, 55...68]]
assert_equal ['soil',        [57...70, 81...95]], stuff = map_from(*stuff)
assert_equal ['fertilizer',  [57...70, 81...95]], stuff = map_from(*stuff)
# { 57...70 => { 57...61 => -4 } }
assert_equal ['water',       [53...57, 61...70, 81...95]], stuff = map_from(*stuff)
assert_equal ['light',       [46...50, 54...63, 74...88]], stuff = map_from(*stuff)
assert_equal ['temperature', [45...56, 78...81, 82...86, 90...99]],
             stuff = map_from(*stuff)
assert_equal ['humidity',    [46...57, 78...81, 82...86, 90...99]],
             stuff = map_from(*stuff)
assert_equal ['location', [46...61, 82...85, 86...90, 93...99]], map_from(*stuff)

@debugging = true
assert_equal 46, main(EXAMPLE)
p main(File.read('05.input'))
