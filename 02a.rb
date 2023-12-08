EXAMPLE = <<~TEXT
  Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
  Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
  Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red
  Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red
  Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green
TEXT

MAX = { 'red' => 12, 'green' => 13, 'blue' => 14 }

def main(input)
  data = input.lines.map do |line|
    line =~ /Game (\d+): (.*)/
    game, sets = $1.to_i, $2
    [game, sets.split(';').map { _1.split(',').map(&:strip).map(&:split) }]
  end
  data.select { possible_game?(_1.last) }.to_h.keys.sum
end

def possible_game?(draws)
  draws.all? { possible_draw?(_1) }
end

def possible_draw?(draw)
  draw.to_h(&:reverse).none? { |color, count| count.to_i > MAX[color] }
end

p main(EXAMPLE) # 8
p main(File.read('02.input')) # 2207
