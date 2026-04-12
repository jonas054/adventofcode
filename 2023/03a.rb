require './03'

def main(input)
  numbers, = parse(input)
  numbers.select { _1[:adjacent] }.map { _1[:value].to_i }.sum
end

p main(EXAMPLE) # 4361
p main(File.read('03.input')) # 525911
