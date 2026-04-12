def map_number(source, map)
  map.each do |dest_start, src_start, length|
    if source.between?(src_start, src_start + length - 1)
      return dest_start + (source - src_start)
    end
  end
  source
end

# Example input
seeds = [79, 14, 55, 13]
seed_to_soil = [[50, 98, 2], [52, 50, 48]]
soil_to_fertilizer = [[0, 15, 37], [37, 52, 2], [39, 0, 15]]
fertilizer_to_water = [[49, 53, 8], [0, 11, 42], [42, 0, 7], [57, 7, 4]]
water_to_light = [[88, 18, 7], [18, 25, 70]]
light_to_temperature = [[45, 77, 23], [81, 45, 19], [68, 64, 13]]
temperature_to_humidity = [[0, 69, 1], [1, 0, 69]]
humidity_to_location = [[60, 56, 37], [56, 93, 4]]

# Processing each seed through the maps
location_numbers = seeds.map do |seed|
  soil = map_number(seed, seed_to_soil)
  fertilizer = map_number(soil, soil_to_fertilizer)
  water = map_number(fertilizer, fertilizer_to_water)
  light = map_number(water, water_to_light)
  temperature = map_number(light, light_to_temperature)
  humidity = map_number(temperature, temperature_to_humidity)
  map_number(humidity, humidity_to_location)
end

# Finding the lowest location number
lowest_location = location_numbers.min
puts "Lowest location number: #{lowest_location}"
