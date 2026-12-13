WAYPOINTS = 'roygbv'.freeze

def main(program)
  index = 0
  program = program.chars
  while program.length > 0
    best = longest_distance(program.uniq, index)
    program = remove(best, program)
    index = count_steps(best, index)
  end
  green index
end

def longest_distance(chars, index)
  chars.max_by { count_steps(it, index) }
end

def count_steps(char, index)
  index += 1
  index += 1 while WAYPOINTS[index % WAYPOINTS.length] != char
  index
end

def remove(char, program)
  ix = program.index(char)
  program.delete_at(ix)
  program
end

main('rybryb') # 32
main('vrvbvg') # 33
main('groovyyoyo') # 55
main('roygbvroygbvroygbv') # 103

main(File.read('02.txt').strip) # 6337
