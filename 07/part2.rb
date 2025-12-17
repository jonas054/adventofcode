# frozen_string_literal: true

EXAMPLE = <<~TEXT
  .......S.......
  ...............
  .......^.......
  ...............
  ......^.^......
  ...............
  .....^.^.^.....
  ...............
  ....^.^...^....
  ...............
  ...^.^...^.^...
  ...............
  ..^...^.....^..
  ...............
  .^.^.^.^.^...^.
  ...............
TEXT

DOWN = 0 + 1i
LEFT = -1
RIGHT = 1

def main(input)
  @manifold = input.lines.map(&:chomp)
  timelines(Complex(@manifold[0].index('S')))
end

def timelines(beam)
  return 1 if beam.imag == @manifold.length - 1

  beam += DOWN
  @timelines ||= {}
  @timelines[beam - DOWN] ||= if @manifold[beam.imag][beam.real] == '^'
                                if beam.real.zero?
                                  timelines(beam + RIGHT)
                                elsif beam.real == @manifold[0].length - 1
                                  timelines(beam + LEFT)
                                else
                                  timelines(beam + LEFT) + timelines(beam + RIGHT)
                                end
                              else
                                timelines(beam)
                              end
end

green main(EXAMPLE) # 40
green main(File.read('input.txt')) # 17921968177009
