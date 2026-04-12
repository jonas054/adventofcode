require './06'

def main(input) = run(input, &:split)

p main(EXAMPLE) # 288
p main(File.read('06.input')) # 1083852
