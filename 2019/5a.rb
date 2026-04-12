require './intcode'

# p run('1002,4,3,4,33')
# p run('1101,100,-1,4,0')

Intcode.run(File.read('5.input').chomp, 1) { p _1 }
