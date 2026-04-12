EXAMPLE = <<~TEXT
  1abc2
  pqr3stu8vwx
  a1b2c3d4e5f
  treb7uchet
TEXT

def main(input)
  input.lines.map { _1.chars.grep(/[0-9]/).values_at(0, -1).join.to_i }.sum
end

p main(EXAMPLE) # 142
p main(File.read('01.input')) # 56049
