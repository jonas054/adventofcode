# frozen_string_literal: true

EXAMPLE = <<~TEXT
  aaa: you hhh
  you: bbb ccc
  bbb: ddd eee
  ccc: ddd eee fff
  ddd: ggg
  eee: out
  fff: out
  ggg: out
  hhh: ccc fff iii
  iii: out
TEXT

def main(input)
  @table = input.lines.to_h { [$1, $2.split] if _1 =~ /(\w+):([ \w]+)/ }
  all_paths('you').length
end

def all_paths(start)
  start == 'out' ? [[]] : @table[start].sum([]) { |step| all_paths(step).map { [start] + _1 } }
end

green main(EXAMPLE) # 5
green main(File.read('input.txt')) # 674
