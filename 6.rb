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

coordinates = input.scan(/(\d+), (\d+)/).map { |pair| pair.map(&:to_i) }

width = coordinates.map(&:first).max + 2
height = coordinates.map(&:last).max + 1

grid = Array.new(height) { Array.new(width) }

coordinates.each_with_index do |(x, y), ix|
  grid[y][x] = ix + 1
end

def distance(cx, cy, x, y)
  (cx - x).abs + (cy - y).abs
end

height.times do |y|
  width.times do |x|
    next if grid[y][x]

    min_ix = coordinates.size.times.sort_by do |ix|
      distance(coordinates[ix].first, coordinates[ix].last, x, y)
    end
    grid[y][x] = if distance(coordinates[min_ix[0]].first, coordinates[min_ix[0]].last, x, y) ==
                    distance(coordinates[min_ix[1]].first, coordinates[min_ix[1]].last, x, y)
                   0
                 else
                   min_ix[0] * -1 - 1
                 end
  end
end

# show(grid)

infinite_indexes = {}
width.times do |x|
  infinite_indexes[grid[0][x].abs] = true
  infinite_indexes[grid[height - 1][x].abs] = true
end
height.times do |y|
  infinite_indexes[grid[y][0].abs] = true
  infinite_indexes[grid[y][width - 1].abs] = true
end

print 'largest non-infinite area: ',
      grid.flatten
          .map(&:abs)
          .group_by(&:to_i)
          .map { |key, array| [key, array.length] }
          .reject { |key, _count| infinite_indexes.keys.include?(key) }
          .map(&:last)
          .max,
      "\n"
# 4284
