# input = <<~INPUT
#   position=< 9,  1> velocity=< 0,  2>
#   position=< 7,  0> velocity=<-1,  0>
#   position=< 3, -2> velocity=<-1,  1>
#   position=< 6, 10> velocity=<-2, -1>
#   position=< 2, -4> velocity=< 2,  2>
#   position=<-6, 10> velocity=< 2, -2>
#   position=< 1,  8> velocity=< 1, -1>
#   position=< 1,  7> velocity=< 1,  0>
#   position=<-3, 11> velocity=< 1, -2>
#   position=< 7,  6> velocity=<-1, -1>
#   position=<-2,  3> velocity=< 1,  0>
#   position=<-4,  3> velocity=< 2,  0>
#   position=<10, -3> velocity=<-1,  1>
#   position=< 5, 11> velocity=< 1, -2>
#   position=< 4,  7> velocity=< 0, -1>
#   position=< 8, -2> velocity=< 0,  1>
#   position=<15,  0> velocity=<-2,  0>
#   position=< 1,  6> velocity=< 1,  0>
#   position=< 8,  9> velocity=< 0, -1>
#   position=< 3,  3> velocity=<-1,  1>
#   position=< 0,  5> velocity=< 0, -1>
#   position=<-2,  2> velocity=< 2,  0>
#   position=< 5, -2> velocity=< 1,  2>
#   position=< 1,  4> velocity=< 2,  1>
#   position=<-2,  7> velocity=< 2, -2>
#   position=< 3,  6> velocity=<-1, -1>
#   position=< 5,  0> velocity=< 1,  0>
#   position=<-6,  0> velocity=< 2,  0>
#   position=< 5,  9> velocity=< 1, -2>
#   position=<14,  7> velocity=<-2,  0>
#   position=<-3,  6> velocity=< 2, -1>
# INPUT

input = File.read('10.txt')

stars = input.lines.map do |line|
  # rubocop:todo Layout/LineLength
  unless line =~ /position=< *([-0-9]+), *([-0-9]+)> velocity=< *([-0-9]+), *([-0-9]+)>/
    raise line
  end
  # rubocop:enable Layout/LineLength

  { position: Complex($1.to_i, $2.to_i), velocity: Complex($3.to_i, $4.to_i) }
end

def display(stars) # rubocop:todo Metrics/CyclomaticComplexity, Metrics/AbcSize
  positions = stars.map { |star| star[:position] }
  x_range = positions.map(&:real)
  y_range = positions.map(&:imag)
  size = (x_range.max - x_range.min) * (y_range.max - y_range.min)
  if size < 1000
    (y_range.min..y_range.max).each do |y|
      (x_range.min..x_range.max).each do |x|
        print positions.include?(Complex(x, y)) ? '#' : '.'
      end
      puts
    end
    exit
  end
  size
end

def move(stars)
  stars.each { |star| star[:position] += star[:velocity] }
end

smallest = nil
seconds = 0
loop do
  size = display(stars)
  smallest = [smallest || size, size].min
  p seconds += 1
  move(stars)
end
