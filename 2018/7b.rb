# input = <<~INPUT
#   Step C must be finished before step A can begin.
#   Step C must be finished before step F can begin.
#   Step A must be finished before step B can begin.
#   Step A must be finished before step D can begin.
#   Step B must be finished before step E can begin.
#   Step D must be finished before step E can begin.
#   Step F must be finished before step E can begin.
# INPUT

input = File.read('7.txt')

BASE_TIME = 60
NR_OF_WORKERS = 5

def main(input)
  parse(input)
  time = 0
  @available = @results.keys - @prerequisites.keys
  @workers = {}
  while @available.any?
    assign_work while work_can_be_assigned?
    while @workers.any?
      time = work_for_one_second(time)
      handle_finished_work
      assign_work while work_can_be_assigned?
    end
  end
  debug time
end

def parse(input)
  @prerequisites = Hash.new([]) # rubocop:todo Lint/SharedMutableDefault
  @results = Hash.new([]) # rubocop:todo Lint/SharedMutableDefault

  input.split(/\s*\n\s*/).each do |line|
    next unless line =~ /Step (\w+) must be finished before step (\w+) can begin./

    before, after = $1, $2
    @prerequisites[after] += [before]
    @results[before] += [after]
  end
end

def work_can_be_assigned?
  @workers.size < NR_OF_WORKERS && @available.any?
end

def assign_work
  @available.sort!
  item = @available.shift
  @workers[item] = BASE_TIME + item.ord - 'A'.ord + 1
  puts Rainbow(available: @available, workers: @workers).green
end

def work_for_one_second(time)
  info time: time, available: @available, workers: @workers
  @workers.each_key { |key| @workers[key] -= 1 }
  time + 1
end

def handle_finished_work
  @workers.select { |_key, value| value.zero? }.each_key do |item|
    handle_one_finished_item(item)
  end
  @workers.delete_if { |_key, value| value.zero? }
end

def handle_one_finished_item(item)
  @finished ||= []
  @finished << item
  new_available = @results[item].select do |n|
    (@prerequisites[n] - @finished).empty?
  end
  if new_available.any?
    warning "Finished #{item} so can start with #{new_available.join(',')}"
    @available += new_available
  end
  @available -= [item]
end

main(input)
# 864
