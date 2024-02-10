EXAMPLE = <<~TEXT
  #.##..##.
  ..#.##.#.
  ##......#
  ##......#
  ..#.##.#.
  ..##..##.
  #.#.##.#.

  #...##..#
  #....#..#
  ..##..###
  #####.##.
  #####.##.
  ..##..###
  #....#..#
TEXT

@search = {}

def main(input)
  input.split("\n\n").sum do |pattern|
    mirror_point = find_mirror_point(pattern.lines)

    if mirror_point.empty?
      find_mirror_point(transpose(pattern)).first * 100
    else
      mirror_point.first
    end
  end
end

def transpose(pattern) = pattern.lines.map(&:chomp).map(&:chars).transpose.map(&:join)
def find_mirror_point(lines) = lines.map { mirror_points(_1.chomp) }.reduce { _1 & _2 }

def mirror_points(line)
  1.upto(line.length - 1).select do |ix|
    left = line[...ix].reverse
    right = line[ix..]
    shortest = [left, right].map(&:length).min
    right[0, shortest] == left[0, shortest]
  end
end

assert_equal 405, main(EXAMPLE)
assert_equal 31_265, main(File.read('13.input'))
green 'ok'
