EXAMPLE = <<~TEXT.freeze
  ULL
  RRDDD
  LURDL
  UUUUD
TEXT

def run(input, keys, x, y)
  input.lines.map do |line|
    line.chomp.each_char do |char|
      old = [x, y]
      case char
      when 'U' then y -= 1
      when 'D' then y += 1
      when 'L' then x -= 1
      when 'R' then x += 1
      end
      x, y = old if [x, y].any? { it < 0 || it >= keys.size } || keys[y][x] == ' '
    end
    keys[y][x]
  end.join
end

if __FILE__ == $PROGRAM_NAME
  keys = %w[123 456 789]
  puts run(EXAMPLE, keys, 1, 1) # 1985
  puts run(File.read('02.input'), keys, 1, 1) # 73597
end
