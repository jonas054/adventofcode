require './06'

def main(input) = run(input) { [_1.gsub(/ +/, '')] }

p main(EXAMPLE) # 71503
p main(File.read('06.input')) # 23501589
