@grid = {}

def power_level(x, y, serial_number)
  @grid[serial_number] ||= []
  @grid[serial_number][y] ||= []
  @grid[serial_number][y][x] ||= begin
    rack_id = x + 10
    hundreds(rack_id * ((rack_id * y) + serial_number)) - 5
  end
  # info x: x, y: y, power_level: r
end

def hundreds(n)
  n / 100 % 10
end

# raise unless power_level(3, 5, 8) == 4
# raise unless power_level(122, 79, 57) == -5
# raise unless power_level(217, 196, 39) == 0
# raise unless power_level(101, 153, 71) == 4

def total_power(serial_number, size, x, y)
  @total_power ||= {}
  @total_power[[size, x, y, serial_number].to_s] ||= begin
    # puts "total_power #{[size, x, y, serial_number]}"
    total = size.times.map do |y_offset|
      size.times.map do |x_offset|
        power_level(x + x_offset, y + y_offset, serial_number)
      end
    end
    total.flatten.sum
  end
end

def smart_total_power(serial_number, size, x, y) # rubocop:todo Metrics/AbcSize
  return total_power(serial_number, size, x, y) if size < 16

  if size.even?
    half = size / 2
    [smart_total_power(serial_number, half, x, y),
     smart_total_power(serial_number, half, x + half, y),
     smart_total_power(serial_number, half, x + half, y + half),
     smart_total_power(serial_number, half, x, y + half)].sum
  else
    total = smart_total_power(serial_number, size - 1, x + 1, y + 1)
    (1...size).each { |i| total += power_level(x, y + i, serial_number) }
    (0...size).each { |i| total += power_level(x + i , y, serial_number) }
    total
  end
end

raise unless total_power(8, 3, 3, 5) == -15
raise unless smart_total_power(8, 3, 3, 5) == -15

def best(serial_number, size)
  (1..(301 - size)).map do |y|
    (1..(301 - size)).map do |x|
      [x, y, size, smart_total_power(serial_number, size, x, y)]
    end
  end.flatten(1).max_by(&:last)
end

# debug best(18, 3) # 33,45 => 29
# debug best(42, 3) # 21,61 => 30

def main(serial_number)
  record = [0]
  step = 1
  size = 1
  while size <= 300
    result = best(serial_number, size)
    if result.last > record.last
      info size => result
      record = result
    else
      debug size => result
    end
    size += step
    step += 1 if result.last < 0
    step = 1 if result.last > 0
  end

  info record[0, 3].join(',')
end

main(9221)
info 'ok'
