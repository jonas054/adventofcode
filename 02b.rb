EXAMPLE = <<~TEXT
  Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
  Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
  Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red
  Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red
  Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green
TEXT

def main(input)
  data = input.lines.to_h do |line|
    line =~ /Game (\d+): (.*)/
    game, sets = $1.to_i, $2
    [game, sets.split(';').map { _1.split(',').map(&:strip).map(&:split) }]
  end
  data.values.map do |draws|
    max = { 'red' => 0, 'green' => 0, 'blue' => 0 }
    draws.each { |d| draw(d.to_h(&:reverse), max) }
    max.values.reduce(:*)
  end.sum
end

def draw(d, max)
  max.each { |color, count| max[color] = [count, d[color].to_i].max }
end

p main(EXAMPLE) # 2286
p main(File.read('02.input')) # 62241
