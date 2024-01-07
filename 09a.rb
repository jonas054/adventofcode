EXAMPLE = <<~TEXT
  0 3 6 9 12 15
  1 3 6 10 15 21
  10 13 16 21 30 45
TEXT

def main(input)
  input.lines.map { _1.split.map(&:to_i) }.sum do |row|
    data = [row]
    until row.all? { _1 == 0 }
      row = row.each_cons(2).map { _2 - _1 }
      data << row
    end
    data.last << 0
    data.reverse.each_cons(2) do |previous, data_row|
      data_row << data_row.last + previous.last
    end
    data.first.last
  end
end

p main(EXAMPLE) # 114
p main(File.read('09.input')) # 1930746032
