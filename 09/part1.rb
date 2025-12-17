# frozen_string_literal: true

EXAMPLE = <<~TEXT
  7,1
  11,1
  11,7
  9,7
  9,5
  2,5
  2,3
  7,3
TEXT

def main(input)
  input.lines.map { _1.chomp.split(',').map(&:to_i) }.combination(2).map { area(_1, _2) }.max
end

def area(corner1, corner2)
  x1, y1 = corner1
  x2, y2 = corner2
  (x1 - x2 + 1).abs * (y1 - y2 + 1).abs
end

green main(EXAMPLE)
green main(File.read('input.txt'))
