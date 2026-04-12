EXAMPLE = <<~TEXT
  two1nine
  eightwothree
  abcone2threexyz
  xtwone3four
  4nineeightseven2
  zoneight234
  7pqrstsixteen
TEXT

DIGIT_NAMES = %w[one two three four five six seven eight nine]
FORWARD = /#{DIGIT_NAMES.join('|')}|[0-9]/
BACKWARD = /#{DIGIT_NAMES.join('|').reverse}|[0-9]/

def main(input)
  input.lines.map do |line|
    [line[FORWARD], line.reverse[BACKWARD].reverse].map do |match|
      to_number(match).to_s
    end.join.to_i
  end.sum
end

def to_number(s)
  s.length == 1 ? s.to_i : DIGIT_NAMES.index(s) + 1
end

p main(EXAMPLE) # 281
p main(File.read('01.input')) # 54530
