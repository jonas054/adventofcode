EXAMPLE = %w[
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
].freeze

def main(sorting_direction)
  p product_of(EXAMPLE, sorting_direction)
  p product_of(File.read('01.txt').split, sorting_direction)
end

def product_of(numbers, sorting_direction)
  numbers
    .group_by(&:to_i)
    .sort_by { |_key, values| sorting_direction * values.length }
    .last(3)
    .map(&:first)
    .reduce(:*)
end

main(1)
main(-1)
