class Valve
  attr_accessor :name, :flow_rate, :tunnels

  def initialize(name, flow_rate, tunnels)
    @name = name
    @flow_rate = flow_rate
    @tunnels = tunnels
  end
end

def get_max_pressure_release(valves, time_remaining, visited = [])
  # base case: no time remaining or no valves left to visit
  return 0 if time_remaining == 0 || valves.empty?

  max_pressure_release = 0

  # try opening each valve and recursively find the maximum pressure release
  valves.each do |valve|
    next_valves = valves - [valve]

    # don't visit a valve that has already been visited
    next if visited.include?(valve.name)

    next_valves += valves.select { |v| valve.tunnels.include?(v.name) }
    pressure_release = valve.flow_rate +
                       get_max_pressure_release(next_valves,
                                                time_remaining - 2,
                                                visited + [valve.name])
    max_pressure_release = [max_pressure_release, pressure_release].max
  end

  # try not opening any valves and recursively find the maximum pressure release
  pressure_release = get_max_pressure_release(valves, time_remaining - 1, visited)
  [max_pressure_release, pressure_release].max
end

# example input
valves = [
  Valve.new('AA', 0, %w[DD II BB]),
  Valve.new('BB', 13, %w[CC AA]),
  Valve.new('CC', 2, %w[DD BB]),
  Valve.new('DD', 20, %w[CC AA EE]),
  Valve.new('EE', 3, %w[FF DD]),
  Valve.new('FF', 0, %w[EE GG]),
  Valve.new('GG', 0, %w[FF HH]),
  Valve.new('HH', 22, ['GG']),
  Valve.new('II', 0, %w[AA JJ]),
  Valve.new('JJ', 21, ['II'])
]
time_remaining = 30

max_pressure_release = get_max_pressure_release(valves, time_remaining)
puts "Maximum pressure release: #{max_pressure_release}"
