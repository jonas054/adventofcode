require './04'

def main(input)
  input.lines.sum do |line|
    _, winning, mine = parse(line)
    points((winning & mine).size)
  end
end

def points(nr_of_matching) = nr_of_matching == 0 ? 0 : 2**(nr_of_matching - 1)

p main(EXAMPLE) # 13
p main(File.read('04.input')) # 28538
