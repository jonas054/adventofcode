require './17a'

def main(input)
  jets = input.lines.first.chomp.chars
  initial_rocks, interval, group_height = do_test_run(jets)
  @jet_ix = -1
  @board = []
  highest_rock = 0
  initial_rocks.times do |rock_ix|
    highest_rock = release_one_rock(rock_ix, highest_rock, jets)
  end
  groups = 1_000_000_000_000 / interval - 1
  highest_rock += groups * group_height
  ((initial_rocks + groups * interval)...1_000_000_000_000).each do |rock_ix|
    highest_rock = release_one_rock(rock_ix, highest_rock, jets)
  end
  green highest_rock
end

def do_test_run(jets)
  @jet_ix = -1
  @board = []
  highest_rock = 0
  prev = 0
  diffs = {}
  max = 4_000
  sample_point = 10
  max.times do |rock_ix|
    highest_rock = release_one_rock(rock_ix, highest_rock, jets)
    next unless (rock_ix + 1) % ROCKS.size == 0

    jet_pos = @jet_ix % jets.size
    if jet_pos == sample_point
      diffs[rock_ix + 1] = highest_rock - prev
      prev = highest_rock
    elsif jet_pos < sample_point
      sample_point = jet_pos
    end
  end
  [diffs.first.first, diffs.keys[-1] - diffs.keys[-2], diffs.values.last]
end

main(EXAMPLE) # 1514285714288
main(File.read('17.input')) # 1537175792495
