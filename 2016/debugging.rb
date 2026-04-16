def output_with_color(color, *args)
  args.each do |arg|
    puts(('  ' * (caller.length - 4)) + Rainbow(arg).send(color))
  end
end

def debug(*)
  output_with_color(:yellow, *)
end

def info(*)
  output_with_color(:cyan, *)
end

def warning(*)
  output_with_color(:pink, *)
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

def read_code(line)
  file_name, line_number = $1, $2.to_i if line =~ /(.*):(\d+):in/
  info line: line, file_name: file_name, line_number: line_number
  File.read(file_name).lines[line_number - 1].chomp
end
