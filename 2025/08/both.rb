# frozen_string_literal: true

EXAMPLE = <<~TEXT
  162,817,812
  57,618,57
  906,360,560
  592,479,940
  352,342,300
  466,668,158
  542,29,236
  431,825,988
  739,650,466
  52,470,668
  216,146,977
  819,987,18
  117,168,530
  805,96,715
  346,949,466
  970,615,88
  941,993,340
  862,61,35
  984,92,344
  425,690,689
TEXT

def main(input, turns = 1_000_000)
  circuits = []
  input.lines.map { _1.split(',').map(&:to_i) }.combination(2)
       .sort_by { |(x1, y1, z1), (x2, y2, z2)| (x1 - x2)**2 + (y1 - y2)**2 + (z1 - z2)**2 }
       .first(turns).each do |from, to|
    ix_from, ix_to = [from, to].map { |point| circuits.index { _1.include?(point) } }

    if ix_from.nil? && ix_to.nil? # Neither in an existing circuit?
      circuits << [from, to]
    elsif ix_from && ix_to && ix_from != ix_to # Both are in a circuit, but not the same one?
      circuits[ix_from] += circuits[ix_to]
      circuits.delete_at(ix_to)
    else
      { ix_from => to, ix_to => from }.each { circuits[_1] = (circuits[_1] + [_2]).uniq if _1 }
    end
    return from[0] * to[0] if circuits[0].length == input.lines.length # Part 2
  end
  circuits.map(&:length).max(3).reduce(:*) # Part 1
end

assert_equal 40, main(EXAMPLE, 10)
assert_equal 121_770, main(File.read('input.txt'), 1000)

assert_equal 25_272, main(EXAMPLE)
assert_equal 7_893_123_992, main(File.read('input.txt'))
green 'ok'
