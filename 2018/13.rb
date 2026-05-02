# input = <<~'INPUT'
#   /->-\
#   |   |  /----\
#   | /-+--+-\  |
#   | | |  | v  |
#   \-+-/  \-+--/
#     \------/
# INPUT

input = File.read('track.sq')

LEFT, STRAIGHT, RIGHT = 0, 1, 2

TURNS = {
  LEFT     => { '^' => '<', '<' => 'v', 'v' => '>', '>' => '^' },
  STRAIGHT => { '^' => '^', '>' => '>', 'v' => 'v', '<' => '<' },
  RIGHT    => { '^' => '>', '>' => 'v', 'v' => '<', '<' => '^' }
}.freeze

CURVES = {
  '\\' => { '>' => 'v', 'v' => '>', '<' => '^', '^' => '<' },
  '/'  => { '>' => '^', 'v' => '<', '<' => 'v', '^' => '>' }
}.freeze

DIRECTIONS = { '^' => 0 - 1i, 'v' => 0 + 1i, '<' => -1, '>' => 1 }.freeze

def setup(input)
  @track = input.lines
  @carts = []
  @track.each_with_index do |row, y|
    row.chars.each_with_index do |char, x|
      next unless cart?(char)

      @carts << {
        char:  char,
        pos:   Complex(x, y),
        under: %w[^ v].include?(char) ? '|' : '-',
        turn:  LEFT
      }
    end
  end
end

def run_one_tick
  @new_track = @track.map(&:dup)
  @track.each_with_index do |row, y|
    row.chars.each_with_index do |char, x|
      if cart?(char)
        move(Complex(x, y), x + DIRECTIONS[char].real,
             y + DIRECTIONS[char].imag)
      end
    end
  end
  @track = @new_track
end

def move(from, x, y) # rubocop:todo Metrics/AbcSize, Metrics/MethodLength
  if cart?(@new_track[y][x])
    @track = @new_track
    @track[y][x] = 'X'
    puts "Collision at #{x},#{y}"
    throw :exit
  end
  cart = @carts.find { |c| c[:pos] == from }
  @new_track[from.imag][from.real] = cart[:under]
  case @track[y][x]
  when '\\', '/'
    cart[:char] = CURVES[@track[y][x]][cart[:char]]
  when '+'
    cart[:char] = TURNS[cart[:turn]][cart[:char]]
    cart[:turn] = (cart[:turn] + 1) % 3
  end
  cart[:under] = @track[y][x]
  cart[:pos] = Complex(x, y)
  @new_track[y][x] = cart[:char]
end

def cart?(char)
  %w[^ v < >].include?(char)
end

NICE_ARROWS = { '>' => '▶', '<' => '◀', '^' => '▲', 'v' => '▼' }.freeze

print "\033[2J" # Clear screen.
setup(input)
sleep_time = 0.1
catch(:exit) do
  loop do
    run_one_tick
    # Set cursor at top left.
    puts "\033[0;0H", @track.join.gsub(/[><^v]/) { Rainbow(NICE_ARROWS[it]).green }
    sleep sleep_time *= 0.995
  end
end
