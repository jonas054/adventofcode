EXAMPLE = <<~'TEXT'
  .|...\....
  |.-.\.....
  .....|-...
  ........|.
  ..........
  .........\
  ..../.\\..
  .-.-/..|..
  .|....-|.\
  ..//.|....
TEXT

def main(input)
  grid = input.lines.map(&:chomp)
  height = grid.length
  width = grid.first.length
  energized = grid.map(&:dup) # map { _1.gsub(/./, '.') }
  energized[0][0] = '⇒'
  beams = [{ pos: 0, dir: 1 }]
  while beams.any?
    new_beams = []
    beams.each do |beam|
      case grid[beam[:pos].imag][beam[:pos].real]
      when '.'
        nil
      when '\\'
        beam[:dir] = Complex(beam[:dir].imag, beam[:dir].real)
      when '/'
        beam[:dir] = Complex(-beam[:dir].imag, -beam[:dir].real)
      when '-'
        if beam[:dir].imag != 0
          new_beams << { pos: beam[:pos], dir: -beam[:dir].imag }
          beam[:dir] = beam[:dir].imag
        end
      when '|'
        if beam[:dir].real != 0
          new_beams << { pos: beam[:pos], dir: Complex(0, -beam[:dir].real) }
          beam[:dir] = Complex(0, beam[:dir].real)
        end
      else
        raise
      end
    end
    beams += new_beams
    beams_to_delete = []
    beams.each do |beam|
      beam[:pos] += beam[:dir]
      if beam[:pos].real < 0 || beam[:pos].imag < 0 ||
         beam[:pos].real >= width || beam[:pos].imag >= height
        beams_to_delete << beam
      end
    end
    beams_to_delete.each { beams.delete(_1) }

    beams_to_delete = []
    beams.each do |beam|
      marker = case beam[:dir]
               when 1      then '⇒'
               when -1     then '⇐'
               when 0 + 1i then '⇓'
               when 0 - 1i then '⇑'
               else raise 'Huh?'
               end
      x = beam[:pos].real
      y = beam[:pos].imag
      if energized[y][x] == marker
        beams_to_delete << beam # A previous beam has headed in the same direction.
      else
        energized[y][x] = marker
      end
    end
    beams_to_delete.each { beams.delete(_1) }
    info beams
    # energized.each { |line| green line }
  end
  energized.join.count('⇒⇐⇓⇑')
end

assert_equal 46, main(EXAMPLE)
assert_equal 7822, main(File.read('16.input')) # too low!
green 'ok'
