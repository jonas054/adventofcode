EXAMPLE = <<~TEXT.freeze
  1163751742
  1381373672
  2136511328
  3694931569
  7463417111
  1319128137
  1359912421
  3125421639
  1293138521
  2311944581
TEXT

DIRECTIONS = [1, 0 + 1i, -1, 0 - 1i].freeze

def main(input)
  @matrix = input.lines.map { _1.chomp.chars.map(&:to_i) }
  yield if block_given?
  paths = {}
  path_forward_of_lowest_risk(0 + 0i, paths)
  total_risk = { max => 0 }
  paths.each_key { |pos| total_risk[pos] = total_level(paths[pos]) }
  do_all_corrections(total_risk)
  path = find_final_path(0 + 0i, total_risk)
  # output(path)
  total_level(path)
end

def do_all_corrections(total_risk)
  print 'correcting'
  print '.' while correct(total_risk)
  puts
end

def correct(total_risk)
  any_changes = false
  total_risk.each_key do |pos|
    DIRECTIONS.map { |d| d + pos }.select { inside?(_1) }.each do |other_pos|
      other_risk = risk(other_pos) + total_risk[other_pos]
      next unless other_risk < total_risk[pos]

      total_risk[pos] = other_risk
      any_changes = true
    end
  end
  any_changes
end

def path_forward_of_lowest_risk(start, paths)
  return [] if start == max

  cached = paths[start] and return cached

  best = next_step_forward(start).min_by do |step|
    risk(step) + total_level(path_forward_of_lowest_risk(step, paths))
  end
  paths[start] = [best] + path_forward_of_lowest_risk(best, paths)
end

def find_final_path(start, total_risk)
  return [] if start == max

  positions = DIRECTIONS.map { |d| start + d }.select { inside?(_1) }
  best = positions.min_by { |pos| risk(pos) + total_risk[pos] }
  [best] + find_final_path(best, total_risk)
end

def next_step_forward(start) = [start + 1, start + 1i].select { inside?(_1) }
def inside?(pos) = (0..max_x).cover?(pos.real) && (0..max_y).cover?(pos.imag)
def max = Complex(max_x, max_y)
def max_x = @matrix[0].length - 1
def max_y = @matrix.length - 1
def total_level(points) = points.map { risk(_1) }.sum
def risk(pos) = @matrix[pos.imag][pos.real]

def output(path)
  @matrix.each_with_index do |row, y|
    row.each_with_index do |value, x|
      pos = Complex(x, y)
      print(path.include?(pos) || pos == 0 ? Rainbow(value).yellow : value)
    end
    puts
  end
end

if $PROGRAM_NAME == __FILE__
  p main(EXAMPLE) # 40
  p main(File.read('15.input')) # 741
end
