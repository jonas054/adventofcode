class DeterministicDie
  attr_reader :rolls

  def initialize
    @rolls = 0
    @next = 1
  end

  def roll_three_times
    roll + roll + roll
  end

  def roll
    @rolls += 1
    result = @next
    @next = @next == 100 ? 1 : @next + 1
    result
  end
end

def main(input)
  scores = { 1 => 0, 2 => 0 }
  d = DeterministicDie.new
  loop do
    input.dup.each do |player, position|
      position = (position + d.roll_three_times) % 10
      position = 10 if position == 0
      input[player] = position
      scores[player] += position
      next unless scores[player] >= 1000

      return scores[3 - player] * d.rolls
    end
  end
end

p main(1 => 4, 2 => 8)
p main(1 => 6, 2 => 7)
