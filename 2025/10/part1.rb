# frozen_string_literal: true

EXAMPLE = <<~TEXT
  [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
  [...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
  [.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}
TEXT

def main(input)
  input.lines.map(&:chomp).sum do |line|
    next unless line =~ /\[(.*)\] (\(.*\)) \{(.*)\}/

    @goal = $1
    @buttons = $2.split.map { _1[1..-2].split(',').map(&:to_i) }

    @fewest_pushes = {}
    fewest_pushes('.' * @goal.length, [])
  end
end

def fewest_pushes(from, passed_steps)
  @fewest_pushes[from] ||= if from == @goal
                             0
                           else
                             lights = @buttons.map { push(_1, from) } - passed_steps
                             lights.map do |light|
                               1 + fewest_pushes(light, passed_steps + [light])
                             end.min || 1_000_000_000
                           end
end

def push(button, from)
  new_lights = from.dup
  button.each { new_lights[_1] = new_lights[_1] == '.' ? '#' : '.' }
  new_lights
end

if $PROGRAM_NAME == __FILE__
  green main(EXAMPLE) # 7
  green main(File.read('input.txt')) # 507
end
