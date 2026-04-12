require './3'

main(File.read('3.input').lines.map(&:chomp))

pp @grid.select { _2[:who] == :crossing }.values.map { |h| h[:first] + h[:second] }.min
