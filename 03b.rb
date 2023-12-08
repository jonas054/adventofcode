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

def main(input)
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

  symbols.select { _2 == '*' }.keys.sum do |pos|
    values = numbers.select { _1[:adjacent] == pos }.map { _1[:value].to_i }
    values.length == 2 ? values.reduce(:*) : 0
  end
end

p main(EXAMPLE) # 467835
p main(File.read('03.input')) # 75805607
