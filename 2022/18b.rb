require './18a'

def main(input)
  @cubes = parse(input).map { [_1, 1] }.to_h
  either = @cubes.merge(find_the_outside)
  trapped = {}
  each_position(1) { |pos| trapped[pos] = 1 unless either.key?(pos) }

  either = @cubes.merge(trapped)
  blocked_surfaces = @cubes.keys.map { |cube| DIRECTIONS.map { either.key?(cube + _1) } }
                           .flatten
                           .count(true)
  p @cubes.size * 6 - blocked_surfaces
end

def find_the_outside
  the_outside = {}
  x0, x1, y0, y1, z0, z1 = x_min, x_max, y_min, y_max, z_min, z_max
  each_position(0) do |pos|
    the_outside[pos] = 1 if !@cubes.key?(pos) && (pos.x == x0 || pos.x == x1 ||
                                                  pos.y == y0 || pos.y == y1 ||
                                                  pos.z == z0 || pos.z == z1)
  end
  loop do
    connected_to_air = {}
    either = @cubes.merge(the_outside)
    each_position(1) do |pos|
      next if either.key?(pos)

      connected_to_air[pos] = 1 if DIRECTIONS.map { the_outside.key?(pos + _1) }.any?
    end
    break if connected_to_air.empty?

    the_outside.merge!(connected_to_air)
  end
  the_outside
end

def each_position(offset)
  ((x_min + offset)..(x_max - offset)).each do |x|
    ((y_min + offset)..(y_max - offset)).each do |y|
      ((z_min + offset)..(z_max - offset)).each { |z| yield Vector(x, y, z) }
    end
  end
end

def x_min = @cubes.keys.map(&:x).min
def x_max = @cubes.keys.map(&:x).max
def y_min = @cubes.keys.map(&:y).min
def y_max = @cubes.keys.map(&:y).max
def z_min = @cubes.keys.map(&:z).min
def z_max = @cubes.keys.map(&:z).max

main(EXAMPLE) # 58
main(File.read('18.input')) # 2018
