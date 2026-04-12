require './05'

class Range
  def intersection(other)
    return nil if max < other.begin || other.max < self.begin

    [self.begin, other.begin].max...([max, other.max].min + 1)
  end

  def deduct(others)
    result = others.map do |other|
      if other.begin == self.begin && other.end < self.end
        other.end...self.end
      elsif other.begin > self.begin && other.end == self.end
        self.begin...other.end
      elsif other.begin > self.begin && other.end < self.end
        [self.begin...other.begin, other.end...self.end]
      else
        raise "#{self}.deduct(#{other})"
      end
    end
    result.flatten
  end
end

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
  new_values = {}
  values.each do |value|
    matching_mapping =
      mapping.select { _1.is_a?(Range) && _1.intersection(value) }
             .to_h { [_1.intersection(value), _2] }
    new_values.merge!(matching_mapping)
  end
  new_values = fix_table(values, new_values)
  ranges = merge(new_values.map { (_1.begin + _2)...(_1.end + _2) }.sort_by(&:min))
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
  values.reject { table.key?(_1) }.each do |range|
    intersectors = table.keys.select { _1.intersection(range) }
    if intersectors.empty?
      result[range] = 0
    elsif !covered?(range, table.keys)
      range.deduct(intersectors).each { result[_1] = 0 }
    end
  end
  result
end

def covered?(range, keys)
  merge(keys.sort_by(&:min)).any? { _1.cover?(range) }
end

p main(EXAMPLE) # 46
p main(File.read('05.input')) # 219529182
