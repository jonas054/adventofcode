# frozen_string_literal: true

EXAMPLE = <<~TEXT
  svr: aaa bbb
  aaa: fft
  fft: ccc
  bbb: tty
  tty: ccc
  ccc: ddd eee
  ddd: hub
  hub: fff
  eee: dac
  dac: fff
  fff: ggg hhh
  ggg: out
  hhh: out
TEXT

def main(input)
  build_table(input)
  multiply_segment_lenghts(%w[svr dac fft out]) + multiply_segment_lenghts(%w[svr fft dac out])
end

def build_table(input)
  @table = input.lines.to_h { [$1, $2.split] if _1 =~ /(\w+):([ \w]+)/ }
  @table.default = []
  @all_paths = {}
end

def multiply_segment_lenghts(segments)
  result = 1
  segments.reverse.each_cons(2) do |to, from|
    info from => to
    result *= all_paths(from, to).length
    break if result.zero?
  end
  debug segments => result
  result
end

def all_paths(start, stop)
  @all_paths ||= {}
  @all_paths["#{start} -> #{stop}"] ||= begin
    info "all_paths(#{start}, #{stop})"
    result = if start == stop
               [[stop]]
             else
               @table[start].sum([]) do |step|
                 all_paths(step, stop).map { [start] + _1 }
               end
             end
    raise if result.include?(start)

    case result.length
    when 0
      nil
    when (1..20)
      pp "#{start}->#{stop}" => result
    else
      info "#{start}->#{stop}" => result.length
    end
    result
  end
end

build_table(File.read('input.txt'))
result = all_paths('xcx', 'out')
green '------'
pp result.length

# green main(EXAMPLE) # 2
# green main(File.read('input.txt'))
