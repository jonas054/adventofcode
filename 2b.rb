# input = %w[abcde
#            fghij
#            klmno
#            pqrst
#            fguij
#            axcye
#            wvxyz]

input = File.read('2.input').lines.map(&:chomp)

def cmp(a, b, operator)
  a.chars.zip(b.chars).select { |x, y| x.send(operator, y) }.map(&:first)
end

correct_pairs =
  input.combination(2).select { |a, b| cmp(a, b, :!=).length == 1 }
raise unless correct_pairs.size == 1

p cmp(*correct_pairs.first, :==).join == 'bpacnmglhizqygfsjixtkwudr'
