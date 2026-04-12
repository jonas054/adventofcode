EXAMPLE = <<~TEXT
  ...#......
  .......#..
  #.........
  ..........
  ......#...
  .#........
  .........#
  ..........
  .......#..
  #...#.....
TEXT

def main(input)
  galaxies = []
  raw_map = make_map(input.lines.map(&:chomp))
  make_map(raw_map.transpose.map(&:join)).each_with_index do |row, y|
    row.each_with_index { |char, x| galaxies << Complex(x, y) if char == '#' }
  end
  galaxies.combination(2).sum { manhattan_distance(_1, _2) }
end

def make_map(lines)
  map = []
  lines.each do |line|
    map << line.chars
    map << line.chars unless line.include?('#')
  end
  map
end

def manhattan_distance(a, b)
  (a.real - b.real).abs + (a.imag - b.imag).abs
end

p main(EXAMPLE) # 374
p main(File.read('11.input'))
