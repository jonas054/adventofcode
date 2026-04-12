EXAMPLE = <<~TEXT
  ???.### 1,1,3
  .??..??...?##. 1,1,3
  ?#?#?#?#?#?#?#? 1,3,1,6
  ????.#...#... 4,1,1
  ????.######..#####. 1,6,5
  ?###???????? 3,2,1
TEXT

def main(input)
  input.lines.sum do |line|
    pattern, counts = line.split
    nr_of_question_marks = pattern.count('?')
    counts = counts.split(',').map(&:to_i)
    (2**nr_of_question_marks).times.count do |i|
      without_question_marks =
        format(pattern.gsub('?', '%s'),
               *format("%0#{nr_of_question_marks}b", i).tr('01', '.#').chars)
      valid?(without_question_marks, counts)
    end
  end
end

def valid?(line, counts)
  hashes = counts.map { "\#{#{_1}}" }.join('[.]+')
  line =~ /^\.*#{hashes}\.*$/
end

p main(EXAMPLE) # 21
p main(File.read('12.input')) # 7236
