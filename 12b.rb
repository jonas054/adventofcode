EXAMPLE = <<~TEXT
  ???.### 1,1,3
  .??..??...?##. 1,1,3
  ?#?#?#?#?#?#?#? 1,3,1,6
  ????.#...#... 4,1,1
  ????.######..#####. 1,6,5
  ?###???????? 3,2,1
TEXT

def main(input)
  max = input.lines.size
  input.lines.each_with_index.sum do |line, ix|
    green "#{100 * ix / max}% #{line.chomp}"
    pattern, counts = line.chomp.split
    pattern = ([pattern] * 5).join('?')
    counts = ([counts] * 5).join(',')
    search(pattern + '.', counts.split(',').map(&:to_i))
  end
end

def search(pattern, counts, mode = :next)
  return pattern.include?('#') ? 0 : 1 if counts.empty?
  return 0 if counts.sum > pattern.count('#?')

  case pattern[0]
  when '.'
    mode == :next ? search(pattern[1..], counts) : 0
  when '#'
    if counts.first == 1
      pattern[1] == '#' ? 0 : search(pattern[2..], counts[1..])
    else
      search(pattern[1..], [counts.first - 1] + counts[1..], :continue)
    end
  when '?'
    pattern[0] = '#'
    search(pattern, counts, mode) + (mode == :continue ? 0 : search(pattern[1..], counts))
  end
end

p main(EXAMPLE) # 525152
# p main(File.read('12.input'))
