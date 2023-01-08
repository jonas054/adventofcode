require './17a'

def main(input)
  jets = input.lines.first.chomp.chars
  do_test_run(jets)
  # @jet_ix = -1
  # @board = []
  # highest_rock = 0
  # # After 20 initial rocks, every 35 rocks build 53 in height.
  # initial_rocks = 20
  # initial_rocks.times do |rock_ix|
  #   highest_rock = release_one_rock(rock_ix, highest_rock, jets)
  # end
  # info highest_rock # 36
  # groups = 1_000_000_000_000 / 35 - 1
  # highest_rock += groups * 53
  # #
  # # Rocks                     Height
  # #               20                     36
  # # 20 + 28571428571 * 35     36 + 1514285714263
  # ((initial_rocks + groups * 35)...1_000_000_000_000).each do |rock_ix|
  #   highest_rock = release_one_rock(rock_ix, highest_rock, jets)
  # end
  # green highest_rock
end

def do_test_run(jets)
  @jet_ix = -1
  @board = []
  highest_rock = 0
  prev = 0
  diffs = {}
  max = 100_000
  max.times do |rock_ix|
    highest_rock = release_one_rock(rock_ix, highest_rock, jets)
    if (rock_ix + 1) % ROCKS.size == 0
      diffs[rock_ix + 1] = highest_rock - prev
      prev = highest_rock
    end
  end
  (0..(max / 10)).each do |delta|
    sample = diffs[max - delta * 5]
    table = diffs.select { _2 == sample }
                 .keys
                 .each_cons(2)
                 .map { _2 - _1 }
                 .group_by { _1 }
                 .map { [_1, _2.length] }
                 .sort_by { _2 }
    if table.map { _2 }.sum > 20 && table.size < 3
      pp table
      info sample: sample, hits: table.length
    end
  end
end

# main(EXAMPLE) # 1514285714288
main(File.read('17.input')) # 1514285714292 is too low!
