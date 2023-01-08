require './vector'

EXAMPLE = <<~TEXT.freeze
  2,2,2
  1,2,2
  3,2,2
  2,1,2
  2,3,2
  2,2,1
  2,2,3
  2,2,4
  2,2,6
  1,2,5
  3,2,5
  2,1,5
  2,3,5
TEXT

POSITIVE_DIRECTIONS = [Vector(1, 0, 0), Vector(0, 1, 0), Vector(0, 0, 1)]
DIRECTIONS = POSITIVE_DIRECTIONS + POSITIVE_DIRECTIONS.map { _1 * -1 }

def main(input)
  cubes = parse(input)
  blocked_surfaces =
    cubes.map { |cube| DIRECTIONS.map { cubes.include?(cube + _1) ? 1 : 0 } }.flatten.sum
  p cubes.size * 6 - blocked_surfaces
end

def parse(input) = input.lines.map { _1.chomp.split(',').map(&:to_i) }.map { Vector(*_1) }

if $PROGRAM_NAME == __FILE__
  main(EXAMPLE) # 64
  main(File.read('18.input')) # 3412
end
