# frozen_string_literal: true

EXAMPLE = <<~TEXT
  .......S.......
  ...............
  .......^.......
  ...............
  ......^.^......
  ...............
  .....^.^.^.....
  ...............
  ....^.^...^....
  ...............
  ...^.^...^.^...
  ...............
  ..^...^.....^..
  ...............
  .^.^.^.^.^...^.
  ...............
TEXT

DOWN = 0 + 1i
LEFT = -1
RIGHT = 1

def main(input)
  manifold = input.lines.map(&:chomp)
  beams = [Complex(manifold.first.index('S'))]
  splits = 0
  loop do
    new_beams = []
    beams.each_index do |ix|
      beams[ix] += DOWN
      next unless manifold[beams[ix].imag][beams[ix].real] == '^'

      splits += 1
      new_beams << (beams[ix] + RIGHT) unless (beams[ix] + RIGHT).real >= manifold.first.length
      beams[ix] = (beams[ix] + LEFT).real.negative? ? nil : beams[ix] + LEFT
    end
    beams = (beams + new_beams).uniq
    break if beams.all? { _1.imag == manifold.length - 1 }
  end
  splits
end

green main(EXAMPLE) # 21
green main(File.read('input.txt')) # 1592
