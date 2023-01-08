require './18a'

def main(input)
  @cubes = parse(input)
  the_outside = []
  each_position do |pos|
    the_outside << pos if !@cubes.include?(pos) && (pos.x == x_min || pos.x == x_max ||
                                                    pos.y == y_min || pos.y == y_max ||
                                                    pos.z == z_min || pos.z == z_max)
  end
  loop do
    connected_to_air = []
    each_position do |pos|
      next if @cubes.include?(pos) || the_outside.include?(pos)

      connected_to_air << pos if DIRECTIONS.map { the_outside.include?(pos + _1) }.any?
    end
    break if connected_to_air.empty?

    info connected_to_air.size
    the_outside += connected_to_air
  end

  trapped = []
  each_position do |pos|
    trapped << pos unless @cubes.include?(pos) || the_outside.include?(pos)
  end

  blocked_surfaces =
    @cubes.map { |cube| DIRECTIONS.map { (@cubes + trapped).include?(cube + _1) } }
          .flatten
          .count(true)
  p @cubes.size * 6 - blocked_surfaces
end

def each_position
  (x_min..x_max).each do |x|
    (y_min..y_max).each { |y| (z_min..z_max).each { |z| yield Vector(x, y, z) } }
  end
end

def x_min = @cubes.map(&:x).min
def x_max = @cubes.map(&:x).max
def y_min = @cubes.map(&:y).min
def y_max = @cubes.map(&:y).max
def z_min = @cubes.map(&:z).min
def z_max = @cubes.map(&:z).max

main(EXAMPLE) # 58
main(File.read('18.input')) # 2018
