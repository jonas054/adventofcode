require 'rainbow'

@debugging = true

def output_with_color(color, *args)
  if true || @debugging
    args.each do |arg|
      puts(('  ' * (caller.length - 4)) + Rainbow(arg).send(color))
    end
  end
  args
end

def debug(*)
  output_with_color(:yellow, *)
end

def info(*)
  output_with_color(:cyan, *)
end

def warning(*)
  output_with_color(:blue, *)
end

def error(*)
  output_with_color(:red, *)
end

def green(*)
  output_with_color(:green, *)
end

def assert(condition)
  raise "FAILED: #{read_code(caller[0])}" unless condition
end

def assert_equal(a, b)
  return if a == b

  saved = @debugging
  @debugging = true
  print "\nEXPECTED: "
  output_with_color :red, a.inspect
  print 'WAS:      '
  output_with_color :green, b.inspect
  @debugging = saved

  raise read_code(caller[0]).to_s
end

def read_code(line)
  file_name, line_number = $1, $2.to_i if line =~ /(.*):(\d+):in/
  info line: line, file_name: file_name, line_number: line_number
  File.read(file_name).lines[line_number - 1].chomp
end
