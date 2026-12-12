WAYPOINTS = 'roygbv'.freeze

def count_steps(program)
  index = 0
  program.each_char do |char|
    index += 1
    index += 1 while WAYPOINTS[index % WAYPOINTS.length] != char
  end
  index
end

p count_steps('obbvb') # 16
p count_steps('roygbv') # 11
p count_steps('vbgyor') # 30
p count_steps('vvvvvv') # 35

green count_steps(File.read('02.txt').strip) # 3895
