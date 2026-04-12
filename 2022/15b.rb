EXAMPLE = <<~TEXT.freeze
  Sensor at x=2, y=18: closest beacon is at x=-2, y=15
  Sensor at x=9, y=16: closest beacon is at x=10, y=16
  Sensor at x=13, y=2: closest beacon is at x=15, y=3
  Sensor at x=12, y=14: closest beacon is at x=10, y=16
  Sensor at x=10, y=20: closest beacon is at x=10, y=16
  Sensor at x=14, y=17: closest beacon is at x=10, y=16
  Sensor at x=8, y=7: closest beacon is at x=2, y=10
  Sensor at x=2, y=0: closest beacon is at x=2, y=10
  Sensor at x=0, y=11: closest beacon is at x=2, y=10
  Sensor at x=20, y=14: closest beacon is at x=25, y=17
  Sensor at x=17, y=20: closest beacon is at x=21, y=22
  Sensor at x=16, y=7: closest beacon is at x=15, y=3
  Sensor at x=14, y=3: closest beacon is at x=15, y=3
  Sensor at x=20, y=1: closest beacon is at x=15, y=3
TEXT

def main(input, area_size)
  @sensors = {}
  input.lines.each do |line|
    line =~ /Sensor at x=(-?\d+), y=(-?\d+): closest beacon is at x=(-?\d+), y=(-?\d+)/

    sensor = Complex($1.to_i, $2.to_i)
    @sensors[sensor] = manhattan_distance(sensor - Complex($3.to_i, $4.to_i))
  end
  beacon = find_beacon(area_size)
  p beacon.real * 4_000_000 + beacon.imag
end

# We know from the problem description that there's only one spot in the grid
# that's not reached by any sensor. That means that the beacon we're looking
# for must be just one step away from the reach of one or more sensors. So we
# don't have to search the entire two-dimensional space. We can just walk along
# the border of the area that is reached by each sensor.
def find_beacon(area_size)
  area_range = (0..area_size)
  @sensors.each do |sensor, reach|
    perimeter = reach + 1
    (0..perimeter).each do |i|
      j = perimeter - i
      [Complex(i, j), Complex(-i, j), Complex(-i, -j), Complex(i, -j)].each do |delta|
        candidate = sensor + delta
        return candidate if area_range.cover?(candidate.real) &&
                            area_range.cover?(candidate.imag) &&
                            out_of_reach?(candidate)
      end
    end
  end
end

def out_of_reach?(candidate)
  @sensors.all? { |sensor, reach| manhattan_distance(sensor - candidate) > reach }
end

def manhattan_distance(distance) = distance.real.abs + distance.imag.abs

main(EXAMPLE, 20) # 56000011
main(File.read('15.input'), 4_000_000) # 10996191429555
