# input = '2 3 0 3 10 11 12 1 1 0  1 99  2  1  1  2'.split.map(&:to_i)

input = File.read('8.txt').split.map(&:to_i)

def read(numbers, start_ix) # rubocop:todo Metrics/MethodLength
  nr_of_children = numbers[start_ix]
  nr_of_meta = numbers[start_ix + 1]
  offset = 2
  result = { children: [] }
  nr_of_children.times do
    child = read(numbers, start_ix + offset)
    result[:children] << child
    offset += length_of(child)
  end
  result[:meta] = numbers[start_ix + offset, nr_of_meta]
  result
end

def length_of(node)
  2 + node[:meta].length + node[:children].map { |n| length_of(n) }.sum
end

def meta(node)
  node[:meta] + node[:children].map { |n| meta(n) }.flatten
end

debug meta(read(input, 0)).sum

# 45618
