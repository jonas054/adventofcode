def run(input)
  count_triangles(input.lines.map(&:split))
end

def count_triangles(values)
  values.count do |data|
    data.each_with_index.all? do |length, ix|
      length.to_i < [1, 2].map { data[(ix + _1) % 3].to_i }.sum
    end
  end
end

if __FILE__ == $PROGRAM_NAME
  p run(File.read('03.input')) # 1032
end
