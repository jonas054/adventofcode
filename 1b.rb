list = File.read('1.input').lines.map(&:to_i)

# list = [1, -1]
# list = [3, +3, +4, -2, -4]
# list = [-6, +3, +8, +5, -6]
# list = [7, +7, -2, -7, -4]

sums = { 0 => true }
new_sum = 0
loop do
  list.each do |freq|
    puts new_sum += freq
    exit if sums.key?(new_sum)
    sums[new_sum] = true
  end
end
