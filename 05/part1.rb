# frozen_string_literal: true

EXAMPLE = <<~TEXT
  3-5
  10-14
  16-20
  12-18

  1
  5
  8
  11
  17
  32
TEXT

def main(input)
  ranges = []
  count = 0
  input.lines.map(&:chomp).each do |line|
    if line =~ /(\d+)-(\d+)/
      ranges << Range.new($1.to_i, $2.to_i)
    elsif ranges.any? { _1.cover?(line.to_i) }
      count += 1
    end
  end
  count
end

green main(EXAMPLE) # 3
green main(File.read('input.txt')) # 601
