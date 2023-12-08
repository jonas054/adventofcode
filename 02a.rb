require './02'

MAX = { 'red' => 12, 'green' => 13, 'blue' => 14 }

def main(input)
  data = parse(input)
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
