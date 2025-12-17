# frozen_string_literal: true

EXAMPLE = <<~TEXT
  123 328  51 64
   45 64  387 23
    6 98  215 314
  *   +   *   +
TEXT

def main(input)
  lines = input.lines.map(&:chomp)
  longest = lines.map(&:length).max
  acc = []
  total = 0
  longest.downto(0).map do |ix|
    item = lines.map { _1[ix] }.join
    next if item.strip.empty?

    if item.end_with?('+')
      total += acc.sum + item.to_i
      acc = []
    elsif item.end_with?('*')
      total += acc.reduce(:*) * item.to_i
      acc = []
    else
      acc << item.to_i
    end
  end
  total
end

green main(EXAMPLE) # 3263827
green main(File.read('input.txt'))
