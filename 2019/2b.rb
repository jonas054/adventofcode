require './intcode'

100.times do |verb|
  100.times do |noun|
    result = Intcode.run(File.read('2.input').chomp, nil, [[1, noun], [2, verb]])[0]
    if result == 19_690_720
      p (100 * noun) + verb # 7960
      exit
    end
  end
end
