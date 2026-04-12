# frozen_string_literal: true

EXAMPLE = <<~TEXT
  3-5
  10-14
  16-20
  12-18

  1
  5
  8
  11
  17
  32
TEXT

def main(input)
  ranges = []
  input.lines.map(&:chomp).each do |line|
    ranges << [$1.to_i, $2.to_i] if line =~ /(\d+)-(\d+)/
  end
  ranges.sort!
  (1...ranges.length).each do |ix|
    next unless overlapping?(ranges[ix - 1], ranges[ix])

    lo = [ranges[ix - 1][0], ranges[ix][0]].min
    hi = [ranges[ix - 1][1], ranges[ix][1]].max
    ranges[ix - 1] = nil
    ranges[ix] = [lo, hi]
  end
  ranges.compact!
  ranges.map { _1.last + 1 - _1.first }.sum
end

def overlapping?(a, b)
  a[1] >= b[0] || b[0] <= a[1]
end

green main(EXAMPLE) # 14
green main(File.read('input.txt')) # 356197743135182 is too low
