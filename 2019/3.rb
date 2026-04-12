DIRECTIONS = { 'R' => 1 + 0i, 'L' => -1 + 0i, 'U' => 0 - 1i, 'D' => 0 + 1i }.freeze
@grid = {}

def main(paths)
  follow_path(paths.first, :first) { :first_path }
  follow_path(paths.last, :second) { _1 == :first_path ? :crossing : :second_path }
end

def follow_path(path, steps_key)
  @pos = steps = 0
  path.split(',').each do |command|
    dist = command[1..].to_i
    (1..dist).each do
      steps += 1
      @pos += DIRECTIONS[command[0]]
      @grid[@pos] ||= {}
      @grid[@pos][:who] = yield(@grid[@pos]&.dig(:who))
      @grid[@pos][steps_key] ||= steps
    end
  end
end
