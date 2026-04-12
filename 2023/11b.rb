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

def main(input, expansion)
  galaxies = []
  input.lines.map(&:chomp).each_with_index do |line, y|
    line.chars.each_with_index do |char, x|
      galaxies << Complex(x, y) if char == '#'
    end
  end
  empty_rows = (0...input.lines.length).select { |y| galaxies.none? { _1.imag == y } }
  empty_columns = (0...input.lines[0].chomp.length).select do |x|
    galaxies.none? { _1.real == x }
  end
  expanded_galaxies = galaxies.map do |galaxy|
    dx = empty_columns.count { galaxy.real > _1 } * (expansion - 1)
    dy = empty_rows.count { galaxy.imag > _1 } * (expansion - 1)
    Complex(galaxy.real + dx, galaxy.imag + dy)
  end
  expanded_galaxies.combination(2).sum { manhattan_distance(_1, _2) }
end

def manhattan_distance(a, b) = (a.real - b.real).abs + (a.imag - b.imag).abs

p main(EXAMPLE, 2) # 374
p main(EXAMPLE, 10) # 1030
p main(EXAMPLE, 100) # 8410
p main(File.read('11.input'), 1_000_000) # 357134560737
