# frozen_string_literal: true

EXAMPLE = <<~TEXT
  [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
  [...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
  [.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}
TEXT

def main(input)
  input.lines.map(&:chomp).sum do |line|
    next unless line =~ /\[(.*)\] (\(.*\)) \{(.*)\}/

    buttons = $2.split.map { _1[1..-2].split(',').map(&:to_i) }
    joltage = $3.split(',').map(&:to_i)

    p joltage
    @fewest_pushes = {}
    fewest_pushes([0] * joltage.length, [], buttons, joltage)
  end
end

def fewest_pushes(from, passed_steps, buttons, joltage)
  @fewest_pushes[from] ||= if from == joltage
                             0
                           else
                             lights = buttons.map { push(_1, from) } - passed_steps
                             # info lights
                             lights.map do |light|
                               if light.each_with_index.any? { |bulb, ix| bulb > joltage[ix] }
                                 1_000_000_000
                               else
                                 1 + fewest_pushes(light, passed_steps + [light], buttons, joltage)
                               end
                             end.min || 1_000_000_000
                           end
end

def push(button, from)
  new_lights = from.dup
  button.each { new_lights[_1] += 1 }
  new_lights
end

green main(EXAMPLE)
green main(File.read('input.txt'))
