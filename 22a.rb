EXAMPLE = <<~TEXT.freeze
  on x=-20..26,y=-36..17,z=-47..7
  on x=-20..33,y=-21..23,z=-26..28
  on x=-22..28,y=-29..23,z=-38..16
  on x=-46..7,y=-6..46,z=-50..-1
  on x=-49..1,y=-3..46,z=-24..28
  on x=2..47,y=-22..22,z=-23..27
  on x=-27..23,y=-28..26,z=-21..29
  on x=-39..5,y=-6..47,z=-3..44
  on x=-30..21,y=-8..43,z=-13..34
  on x=-22..26,y=-27..20,z=-29..19
  off x=-48..-32,y=26..41,z=-47..-37
  on x=-12..35,y=6..50,z=-50..-2
  off x=-48..-32,y=-32..-16,z=-15..-5
  on x=-18..26,y=-33..15,z=-7..46
  off x=-40..-22,y=-38..-28,z=23..41
  on x=-16..35,y=-41..10,z=-47..6
  off x=-32..-23,y=11..30,z=-14..3
  on x=-49..-5,y=-3..45,z=-29..18
  off x=18..30,y=-20..-8,z=-3..13
  on x=-41..9,y=-7..43,z=-33..15
  on x=-54112..-39298,y=-85059..-49293,z=-27449..7877
  on x=967..23432,y=45373..81175,z=27513..53682
TEXT

def main(input)
  @cubes = {}

  input.each_line do |line|
    if line !~ /(on|off) x=(-?\d+)\.\.(-?\d+),y=(-?\d+)\.\.(-?\d+),z=(-?\d+)\.\.(-?\d+)/
      raise line
    end

    puts line
    command = Regexp.last_match[1]
    x_min, x_max, y_min, y_max, z_min, z_max = Regexp.last_match[2..].map(&:to_i)
    switch_cubes(command, x_min..x_max, y_min..y_max, z_min..z_max)
  end
  @cubes.values.group_by(&:to_s)['on'].count
end

def switch_cubes(command, x_range, y_range, z_range)
  x_range.select { (-50..50).cover?(_1) }.each do |x|
    y_range.select { (-50..50).cover?(_1) }.each do |y|
      z_range.select { (-50..50).cover?(_1) }.each { |z| @cubes[[x, y, z]] = command }
    end
  end
end

raise unless main(EXAMPLE) == 590_784
raise unless main(File.read('22.input')) == 610_196

green 'ok'
