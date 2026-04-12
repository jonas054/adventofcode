require './3'

main(File.read('3.input').lines.map(&:chomp))

p @grid.select { _2[:who] == :crossing }.keys.map { |c| c.real.abs + c.imag.abs }.min
