require './03a'

def run(input)
  input.lines.map(&:split).transpose.map do |row|
    ix = -1
    count_triangles(row.group_by { (ix += 1) / 3 }.values)
  end.sum
end

if __FILE__ == $PROGRAM_NAME
  p run(File.read('03.input')) # 1838
end
