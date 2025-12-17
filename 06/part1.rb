# frozen_string_literal: true

EXAMPLE = <<~TEXT
  123 328  51 64
   45 64  387 23
    6 98  215 314
  *   +   *   +
TEXT

def main(input)
  input.lines.map(&:split).transpose.map do |row|
    numbers = row[..-2].map(&:to_i)
    row.last == '+' ? numbers.sum : numbers.reduce(&:*)
  end.sum
end

green main(EXAMPLE) # 4277556
green main(File.read('input.txt'))
