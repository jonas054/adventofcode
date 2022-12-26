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
    if line =~ /Sensor at x=(-?\d+), y=(-?\d+): closest beacon is at x=(-?\d+), y=(-?\d+)/
      @sensors[Complex($1.to_i, $2.to_i)] = Complex($3.to_i, $4.to_i)
    end
  end
  @no_beacons = {}
  @sensors.each do |sensor, closest_beacon|
    green sensor
    mhd = manhattan_distance(closest_beacon - sensor)
    info mhd
    (-mhd..mhd).each do |dy|
      next unless sensor.imag + dy >= 0
      next unless sensor.imag + dy <= area_size

      (-mhd..mhd).each do |dx|
        next unless sensor.real + dx >= 0
        next unless sensor.real + dx <= area_size

        spot = sensor + Complex(dx, dy)
        @no_beacons[spot] = true if manhattan_distance(spot - sensor) <= mhd
      end
    end
  end
  only = (0..area_size).to_a
                       .repeated_permutation(2)
                       .reject { @no_beacons.key?(Complex(_1, _2)) }
  warning size: only.size
  x, y = only.first
  p x * 4_000_000 + y
end

def manhattan_distance(distance) = distance.real.abs + distance.imag.abs

main(EXAMPLE, 20)
# main(File.read('15.input'), 4_000_000)
