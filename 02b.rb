require './02'

def main(input)
  data = parse(input).to_h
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
