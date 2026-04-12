class DiracDie
  def initialize(series)
    @series = series
  end

  def roll_three_times
    roll + roll + roll
  end

  def roll
    raise 'Ran out of dice throws' if @series.empty?

    @series.pop
  end
end

def main(input)
  wins = { 1 => 0, 2 => 0 }
  winners = ''
  [1, 2, 3].repeated_permutation(27 + 24).each do |series|
    w = winner(input.dup, series)
    wins[w] += 1
    winners << w.to_s
    break if wins.values.flatten.sum > 100_000
  end
  winners =~ /(.{108,})\1\1\1\1/ or return

  green length: $1.length, match: $1, instances: winners.scan(/#{$1}/).length
end

def winner(input, series)
  scores = { 1 => 0, 2 => 0 }
  d = DiracDie.new(series)
  loop do
    input.dup.each do |player, position|
      position = (position + d.roll_three_times) % 10
      position = 10 if position == 0
      input[player] = position
      scores[player] += position
      return player if scores[player] >= 21
    end
  end
end

main(1 => 4, 2 => 8)
# p main(1 => 6, 2 => 7)
green 'ok'
