# frozen_string_literal: true

example = %w[11-22
             95-115
             998-1012
             1188511880-1188511890
             222220-222224
             1698522-1698528
             446443-446449
             38593856-38593862
             565653-565659
             824824821-824824827
             2121212118-2121212124]

def main(input, regexp)
  invalid = input.map do |line|
    line =~ /(\d+)-(\d+)/
    first = $1.to_i
    last = $2.to_i
    (first..last).select { |n| n.to_s =~ regexp }
  end
  invalid.flatten.sum
end

puts 'Part 1'
green main(example, /^(.+)\1$/) # 1227775554
green main(File.read('input.txt').split(','), /^(.+)\1$/) # 18595663903

puts 'Part 2'
green main(example, /^(.+)\1+$/) # 4174379265
green main(File.read('input.txt').split(','), /^(.+)\1+$/) # 19058204438
