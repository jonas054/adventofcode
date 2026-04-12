require './vector'

EXAMPLE = <<~TEXT.freeze
  Blueprint 1: \
  Each ore robot costs 4 ore. \
  Each clay robot costs 2 ore. \
  Each obsidian robot costs 3 ore and 14 clay. \
  Each geode robot costs 2 ore and 7 obsidian.
  Blueprint 2: \
  Each ore robot costs 2 ore. \
  Each clay robot costs 3 ore. \
  Each obsidian robot costs 3 ore and 8 clay. \
  Each geode robot costs 3 ore and 12 obsidian.
TEXT

REGEXP = Regexp.new('Blueprint (\\d+): Each ore robot costs (\\d+) ore. ' \
                    'Each clay robot costs (\\d+) ore. ' \
                    'Each obsidian robot costs (\\d+) ore and (\\d+) clay. ' \
                    'Each geode robot costs (\\d+) ore and (\\d+) obsidian.')

Value = Struct.new :amount, :currency

def main(input)
  @table = {}
  input.lines.each do |line|
    raise line unless line =~ REGEXP

    @table[$1.to_i] = {
      'ore' => [Value.new($2.to_i, 'ore')],
      'clay' => [Value.new($3.to_i, 'ore')],
      'obsidian' => [Value.new($4.to_i, 'ore'), Value.new($5.to_i, 'clay')],
      'geode' => [Value.new($6.to_i, 'ore'), Value.new($7.to_i, 'obsidian')]
    }
  end
  make('geode', 24, ['ore'], @table[1])
end

def make(material, _minutes_left, my_robots, blueprint)
  if my_robots.include?(material)
    puts "We can make #{material}!"
  else
    blueprint[material].each do |requisite|
      info need: material, so: requisite
    end
  end
end

main(EXAMPLE)
# main(File.read('19.input'))
