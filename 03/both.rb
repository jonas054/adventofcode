# frozen_string_literal: true

EXAMPLE = <<~TEXT
  987654321111111
  811111111111119
  234234234234278
  818181911112111
TEXT

def main(input, nr_of_digits)
  input.lines.sum { biggest(_1.chomp, nr_of_digits).to_i }
end

BIGGEST = {}

def biggest(string, nr_of_digits)
  BIGGEST["#{string}:#{nr_of_digits}"] ||= 
    if nr_of_digits == 1
      string.chars.max
    elsif string.length == 1
      string[0]
    else
      include_first = string[0] + biggest(string[1..], nr_of_digits - 1)
      skip_first = biggest(string[1..], nr_of_digits)
      [include_first, skip_first].max_by(&:to_i).to_s
    end
end

green main(EXAMPLE, 2) # 357
green main(File.read('input.txt'), 2) # 17316

green main(EXAMPLE, 12) # 3121910778619
green main(File.read('input.txt'), 12) # 171741365473332
