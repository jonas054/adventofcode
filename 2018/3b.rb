# raw = <<~INPUT
#   #1 @ 1,3: 4x4
#   #2 @ 3,1: 4x4
#   #3 @ 5,5: 2x2
# INPUT

raw = File.read('3.input')

def product(x0, width, y0, height)
  (x0...(x0 + width)).to_a.product((y0...(y0 + height)).to_a)
end

overlapping = {}
fabric = {}
raw.lines.map do |line|
  raise line unless line =~ /#(\d+) @ (\d+),(\d+): (\d+)x(\d+)/

  id, x0, y0, width, height = [$1, $2, $3, $4, $5].map(&:to_i)
  product(x0, width, y0, height).each do |x, y|
    fabric[y] ||= {}
    taken = fabric[y][x]
    fabric[y][x] = taken ? 'X' : id
    overlapping[id] ||= false
    overlapping[taken] = overlapping[id] = true if taken
  end
end

p overlapping.reject { |_key, value| value }.keys == [775]
