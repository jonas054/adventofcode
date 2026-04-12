EXAMPLE = <<~TEXT.freeze
  inp x
  mul x -1
TEXT

def main(code)
  run(code, [3] * 14)
end

def run(code, input)
  input.reverse!
  values = { 'w' => 0, 'x' => 0, 'y' => 0, 'z' => 0 }
  code.lines.map(&:chomp).each do |line|
    raise line unless line =~ /([a-z]{3}) ([w-z])( (-?[0-9w-z]))?/

    op, a, b = $1, $2, $4
    b_value = values.key?(b) ? values[b] : b.to_i
    p op: op, a: a, b: b, a => values[a], b => b_value
    case op
    when 'inp' then values[a] = input.pop
    when 'mul' then values[a] *= b_value
    when 'add' then values[a] += b_value
    when 'div' then values[a] /= b_value
    when 'mod' then values[a] = values[a] % b_value
    when 'eql' then values[a] = values[a] == b_value ? 1 : 0
    else raise op
    end
  end
  values
end

#green main(EXAMPLE)
green main(File.read('24.input'))
