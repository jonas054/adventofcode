# input = '2 3 0 3 10 11 12 1 1 0  1 99  2  1  1  2'.split.map(&:to_i)

input = File.read('8.txt').split.map(&:to_i)

def read(numbers, start_ix)
  offset = 2
  children = []
  numbers[start_ix].times do
    children << read(numbers, start_ix + offset)
    offset += length_of(children.last)
  end
  { children: children, meta: numbers[start_ix + offset, numbers[start_ix + 1]] }
end

def length_of(node)
  2 + node[:meta].length + node[:children].map { |n| length_of(n) }.sum
end

def value(node)
  children, meta = node.values_at(:children, :meta)
  return meta.sum if children.empty?

  meta.map { |m| (1..children.length).include?(m) ? value(children[m - 1]) : 0 }.sum
end

debug value(read(input, 0))

# 22306
