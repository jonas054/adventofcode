def power_level(x, y, serial_number)
  rack_id = x + 10
  hundreds(rack_id * ((rack_id * y) + serial_number)) - 5
end

def hundreds(n)
  n / 100 % 10
end

raise unless power_level(3, 5, 8) == 4
raise unless power_level(122, 79, 57) == -5
raise unless power_level(217, 196, 39) == 0
raise unless power_level(101, 153, 71) == 4

def total_power_3x3(x, y, serial_number)
  total = 3.times.map do |y_offset|
    3.times.map do |x_offset|
      power_level(x + x_offset, y + y_offset, serial_number)
    end
  end
  total.flatten.sum
end

raise unless total_power_3x3(3, 5, 8) == -15

def best(serial_number)
  (1..298).map do |y|
    (1..298).map { |x| [x, y, total_power_3x3(x, y, serial_number)] }
  end.flatten(1).max_by(&:last)
end

debug best(18)
debug best(42)
debug best(9221)
