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
    yield(input.lines.map { _1[x] }.tally).first
  end
  puts letters.join
end

# Part 1
main(EXAMPLE) { _1.max_by(&:last) }
main(File.read('6.input')) { _1.max_by(&:last) }

# Part 2
main(EXAMPLE) { _1.min_by(&:last) }
main(File.read('6.input')) { _1.min_by(&:last) }
