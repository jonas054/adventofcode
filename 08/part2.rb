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

def main(input, _turns)
  distance_table = input.lines.map { _1.split(',').map(&:to_i) }.combination(2)
                        .sort_by { distance(_1, _2) }
  circuits = []
  distance_table.each do |from, to|
    ix_from, ix_to = [from, to].map { |point| circuits.index { _1.include?(point) } }

    if ix_from.nil? && ix_to.nil? # Neither in an existing circuit?
      circuits << [from, to]
    elsif ix_from && ix_to && ix_from != ix_to # Both are in a circuit, but not the same one?
      circuits[ix_from] = (circuits[ix_from] + circuits[ix_to] + [from, to]).uniq
      circuits.delete_at(ix_to)
    else
      circuits[ix_from] = (circuits[ix_from] + [to]).uniq if ix_from
      circuits[ix_to] = (circuits[ix_to] + [from]).uniq if ix_to
    end
    return from[0] * to[0] if circuits[0].length == input.lines.length
  end
end

def distance(a, b)
  x1, y1, z1 = a
  x2, y2, z2 = b
  (x1 - x2)**2 + (y1 - y2)**2 + (z1 - z2)**2
end

assert_equal 25_272, main(EXAMPLE, 10)
assert_equal 7_893_123_992, main(File.read('input.txt'), 1000)
green 'ok'
