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
    lines = pattern.lines.map(&:chomp)
    original = find_mirror_point_and_direction(lines)
    found = nil
    lines.each do |line|
      line.length.times do |i|
        flip(line, i)
        new = find_mirror_point_and_direction(lines, *original)
        flip(line, i)
        if new.first
          found = new
          break
        end
      end
      break if found
    end
    found.first * (found.last == :horizontal ? 100 : 1)
  end
end

def flip(line, i)
  line[i] = line[i] == '#' ? '.' : '#'
end

def transpose(lines) = lines.map(&:chars).transpose.map(&:join)

def find_mirror_point_and_direction(lines, exclude_mp = nil, exclude_dir = nil)
  mp = find_mirror_point(lines, exclude_dir == :vertical ? exclude_mp : nil)
  if mp.empty?
    exclude_mp = nil if exclude_dir == :vertical
    [find_mirror_point(transpose(lines), exclude_mp).first, :horizontal]
  else
    [mp.first, :vertical]
  end
end

def find_mirror_point(lines, exclude_mp)
  lines.map { mirror_points(_1, exclude_mp) }.reduce { _1 & _2 }
end

def mirror_points(line, exclude_mp)
  1.upto(line.length - 1).select do |ix|
    next if ix == exclude_mp

    left = line[...ix].reverse
    right = line[ix..]
    shortest = [left, right].map(&:length).min
    right[0, shortest] == left[0, shortest]
  end
end

assert_equal 400, main(EXAMPLE)
assert_equal 39_359, main(File.read('13.input'))
green 'ok'
