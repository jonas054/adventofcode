# frozen_string_literal: true

example = [
  'L68', # to point at 82; during this rotation, it points at 0 once.
  'L30', # to point at 52.
  'R48', # to point at 0.
  'L5', # to point at 95.
  'R60', # to point at 55; during this rotation, it points at 0 once.
  'L55', # to point at 0.
  'L1', # to point at 99.
  'L99', # to point at 0.
  'R14', # to point at 14.
  'L82' # to point at 32; during this rotation, it points at 0 once.
]

def main(input)
  count = 0
  dial = 50
  input.each do |line|
    steps = line.tr('LR', '- ').to_i
    direction = steps.negative? ? -1 : 1
    steps.abs.times do
      dial = (dial + direction) % 100
      count += 1 if dial.zero?
    end
  end
  count
end

green main(example) # 6
green main(File.read('input.txt').lines) # 5941
