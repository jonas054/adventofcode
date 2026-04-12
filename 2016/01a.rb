def blocks_away(path)
  position = 0
  dir = 0 + 1i
  path.split(/[, ]+/).each do |step|
    dir = new_direction(dir, step[0])
    step[1..].to_i.times do
      position += dir
      yield position if block_given?
    end
  end
  manhattan_distance(position)
end

def new_direction(dir, turn)
  case turn
  when 'R' then Complex(dir.imag, -dir.real)
  when 'L' then Complex(-dir.imag, dir.real)
  end
end

def manhattan_distance(position)
  position.real.abs + position.imag.abs
end

if __FILE__ == $PROGRAM_NAME
  p blocks_away('R2, L3') # 5
  p blocks_away('R2, R2, R2') # 2
  p blocks_away('R5, L5, R5, R3') # 12

  p blocks_away(File.read('01.input')) # 239
end
