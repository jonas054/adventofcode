require './03'

def main(input)
  numbers, symbols = parse(input)

  symbols.select { _2 == '*' }.keys.sum do |pos|
    values = numbers.select { _1[:adjacent] == pos }.map { _1[:value].to_i }
    values.length == 2 ? values.reduce(:*) : 0
  end
end

p main(EXAMPLE) # 467835
p main(File.read('03.input')) # 75805607
