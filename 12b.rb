EXAMPLE = <<~TEXT
  ???.### 1,1,3
  .??..??...?##. 1,1,3
  ?#?#?#?#?#?#?#? 1,3,1,6
  ????.#...#... 4,1,1
  ????.######..#####. 1,6,5
  ?###???????? 3,2,1
TEXT

@search = {}

def main(input)
  input.lines.map do |line|
    pattern, counts = line.chomp.split
    search(([pattern] * 5).join('?') + '.',
           ([counts] * 5).join(',').split(',').map(&:to_i))
  end.sum
end

def search(pattern, counts, mode = :next)
  @search[[pattern, counts, mode]] ||=
    if counts.empty?
      pattern.include?('#') ? 0 : 1
    elsif counts.sum > pattern.count('#?')
      0
    else
      rest = pattern[1..]
      case pattern[0]
      when '.'
        mode == :next ? search(rest, counts) : 0
      when '#'
        c = counts.first
        if c == 1
          pattern[1] == '#' ? 0 : search(pattern[2..], counts[1..])
        else
          search(rest, [c - 1] + counts[1..], :continue)
        end
      when '?'
        search("##{rest}", counts, mode) + (mode == :continue ? 0 : search(rest, counts))
      end
    end
end

assert_equal 525_152, main(EXAMPLE)
assert_equal 11_607_695_322_318, main(File.read('12.input'))
green 'ok'
