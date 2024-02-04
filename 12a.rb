MINI_EXAMPLE = <<~TEXT
  ???.### 1,1,3
TEXT

EXAMPLE = <<~TEXT
  ???.### 1,1,3
  .??..??...?##. 1,1,3
  ?#?#?#?#?#?#?#? 1,3,1,6
  ????.#...#... 4,1,1
  ????.######..#####. 1,6,5
  ?###???????? 3,2,1
TEXT

def main(input)
  input.lines.each do |line|
    pattern, counts = line.chomp.split
    debug search(pattern.tr('#', 'A'), counts.split(',').map(&:to_i), '')
  end
end

def search(pattern, counts, matched)
  # info "search(#{pattern.inspect}, #{counts}, #{matched.inspect})"
  if counts.empty?
    return pattern =~ /[A?]/ ? [nil] : [matched + pattern.tr('A', '#')]
  end
  return [nil] if pattern.empty? && counts.any?

  count = counts.first
  rest = pattern[1..]
  case pattern[0]
  when '.'
    search(rest, counts, "#{matched}.")
  when 'A'
    if pattern =~ /A{#{count}}\b/
      if count < pattern.length
        search(pattern[(count + 1)..], counts[1..], "#{matched}#{'#' * count}.")
      else
        search(pattern[count..], counts[1..], "#{matched}#{'#' * count}")
      end
    else
      [nil]
    end
  when '?'
    (search("A#{rest}", counts, matched) +
     search(".#{rest}", counts, matched)).compact
  else
    raise "What? #{pattern}"
  end
end

# assert_equal ['#'], search('A', [1], '')
# assert_equal ['##'], search('AA', [2], '')
# assert_equal ['#'], search('?', [1], '')
# assert_equal ['.#.'], search('.?.', [1], '')
# assert_equal ['#.#'], search('???', [1, 1], '')
# assert_equal ['#.#.###'], search('???.AAA', [1, 1, 3], '')
# assert_equal ['#.#.###'], search('.??..??...?AA.', [1, 1, 3], '')

green 'OK'

main(EXAMPLE)
# p main(File.read('12.input'))
