EXAMPLE_1 = <<~TEXT
  RL

  AAA = (BBB, CCC)
  BBB = (DDD, EEE)
  CCC = (ZZZ, GGG)
  DDD = (DDD, DDD)
  EEE = (EEE, EEE)
  GGG = (GGG, GGG)
  ZZZ = (ZZZ, ZZZ)
TEXT

EXAMPLE_2 = <<~TEXT
  LLR

  AAA = (BBB, BBB)
  BBB = (AAA, ZZZ)
  ZZZ = (ZZZ, ZZZ)
TEXT

def main(input)
  map = {}
  path = nil
  input.lines.each do |line|
    case line
    when /^[LR]+$/
      path = $&
    when /(\w+) = \((\w+), (\w+)\)/
      map[$1] = { 'L' => $2, 'R' => $3 }
    end
  end
  spot = 'AAA'
  ix = -1
  spot = map[spot][path[(ix += 1) % path.length]] until spot == 'ZZZ'
  ix + 1
end

p main(EXAMPLE_1) # 2
p main(EXAMPLE_2) # 6
p main(File.read('08.input')) # 19099
