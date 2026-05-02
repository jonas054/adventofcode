# input = <<~INPUT
#   1, 1
#   1, 6
#   8, 3
#   3, 4
#   5, 5
#   8, 9
# INPUT

input = <<~INPUT
  337, 150
  198, 248
  335, 161
  111, 138
  109, 48
  261, 155
  245, 130
  346, 43
  355, 59
  53, 309
  59, 189
  325, 197
  93, 84
  194, 315
  71, 241
  193, 81
  166, 187
  208, 95
  45, 147
  318, 222
  338, 354
  293, 242
  240, 105
  284, 62
  46, 103
  59, 259
  279, 205
  57, 102
  77, 72
  227, 194
  284, 279
  300, 45
  168, 42
  302, 99
  338, 148
  300, 316
  296, 229
  293, 359
  175, 208
  86, 147
  91, 261
  188, 155
  257, 292
  268, 215
  257, 288
  165, 333
  131, 322
  264, 313
  236, 130
  98, 60
INPUT

LIMIT = 10_000

coordinates = input.scan(/(\d+), (\d+)/).map { |pair| Complex(*pair.map(&:to_i)) }

width = coordinates.map(&:real).max + 1
height = coordinates.map(&:imag).max + 1

def distance(coord, x, y)
  (coord.real - x).abs + (coord.imag - y).abs
end

grid = Array.new(height) { Array.new(width) { 0 } }
height.times do |y|
  width.times do |x|
    coordinates.each do |coord|
   grid[y][x] += distance(coord, x, y) # rubocop:todo Layout/IndentationWidth
    end
  end
end

print 'Number of locations with short total distance: ',
      grid.flatten.count { |dist| dist < LIMIT },
      "\n"

# 35490
