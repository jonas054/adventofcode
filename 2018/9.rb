def main(nr_of_players, nr_of_marbles)
  @circle = [0]
  @current_ix = 0
  @next_marble = 1
  scores = Hash.new(0)
  loop do
    (1..nr_of_players).each do |player|
      scores[player] += insert
      return scores.values.max if @next_marble > nr_of_marbles + 1
    end
  end
end

def insert # rubocop:todo Metrics/MethodLength
  points = 0
  if @next_marble % 23 == 0
    points += @next_marble
    seven_steps_backwards = (@current_ix - 7) % @circle.size
    new_ix = wrap_around(seven_steps_backwards)
    points += @circle[new_ix]
    @circle[new_ix, 1] = []
    @current_ix = new_ix # rubocop:todo Style/IdenticalConditionalBranches
  else
    two_steps_forward = (@current_ix + 2) % @circle.size
    new_ix = wrap_around(two_steps_forward)
    @circle[new_ix, 0] = @next_marble
    @current_ix = new_ix # rubocop:todo Style/IdenticalConditionalBranches
  end
  @next_marble += 1
  points
end

def wrap_around(index)
  if index == 0
    @circle.size
  else
    index
  end
end

def show(nr_of_players, nr_of_marbles)
  result = main(nr_of_players, nr_of_marbles)
  debug "#{nr_of_players} players; last marble is worth #{nr_of_marbles} points: " \
        "high score is #{result}"
  result
end

raise unless show(9, 25) == 32
raise unless show(10, 1618) == 8317
raise unless show(13, 7999) == 146_373
raise unless show(17, 1104) == 2764
raise unless show(21, 6111) == 54_718
raise unless show(30, 5807) == 37_305

raise unless show(441, 71_032) == 393_229
