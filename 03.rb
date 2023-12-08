EXAMPLE = <<~TEXT
  467..114..
  ...*......
  ..35..633.
  ......#...
  617*......
  .....+.58.
  ..592.....
  ......755.
  ...$.*....
  .664.598..
TEXT

def parse(input)
  numbers = []
  symbols = {}
  input.lines.map(&:chomp).each_with_index do |line, row|
    state = :search
    number = ''
    line.chomp.chars.each_with_index do |char, column|
      if char =~ /\d/
        number << char
        state = :number
      else
        symbols[Complex(column, row)] = char if char != '.'
        state = :search
      end
      next if number.empty?
      next if state == :number && column < line.length - 1

      numbers << {
        start: Complex(column - number.length, row),
        value: number
      }
      number = ''
    end
  end

  numbers.each do |nr|
    y = nr[:start].imag
    (y - 1).upto(y + 1) do |im|
      x = nr[:start].real
      (x - 1).upto(x + nr[:value].length) do |re|
        sym = symbols[Complex(re, im)]
        nr[:adjacent] = Complex(re, im) if sym
      end
    end
  end

  [numbers, symbols]
end
