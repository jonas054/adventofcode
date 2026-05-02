EXAMPLE = <<~TEXT.freeze
  eedadn
  drvtee
  eandsr
  raavrd
  atevrs
  tsrnev
  sdttsa
  rasrtv
  nssdts
  ntnada
  svetve
  tesnvt
  vntsnd
  vrdear
  dvrsen
  enarar
TEXT

def main(input)
  letters = input.lines.first.length.times.map do |x|
    yield(input.lines.map { it[x] }.tally).first
  end
  puts letters.join
end

# Part 1
main(EXAMPLE) { it.max_by(&:last) }
main(File.read('6.input')) { it.max_by(&:last) }

# Part 2
main(EXAMPLE) { it.min_by(&:last) }
main(File.read('6.input')) { it.min_by(&:last) }
