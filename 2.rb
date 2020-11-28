# input = %w[abcdef
#            bababc
#            abbcde
#            abcccd
#            aabcdd
#            abcdee
#            ababab]

input = File.read('2.input').lines.map(&:chomp)
counts = input.map { |id| id.chars.group_by(&:to_s).values.map(&:size).uniq }
sum = counts.flatten.group_by(&:to_i)
p sum[2].size * sum[3].size
