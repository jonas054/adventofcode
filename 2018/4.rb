# input = <<~INPUT.lines
#   [1518-11-01 00:00] Guard #10 begins shift
#   [1518-11-01 00:05] falls asleep
#   [1518-11-01 00:25] wakes up
#   [1518-11-01 00:30] falls asleep
#   [1518-11-01 00:55] wakes up
#   [1518-11-01 23:58] Guard #99 begins shift
#   [1518-11-02 00:40] falls asleep
#   [1518-11-02 00:50] wakes up
#   [1518-11-03 00:05] Guard #10 begins shift
#   [1518-11-03 00:24] falls asleep
#   [1518-11-03 00:29] wakes up
#   [1518-11-04 00:02] Guard #99 begins shift
#   [1518-11-04 00:36] falls asleep
#   [1518-11-04 00:46] wakes up
#   [1518-11-05 00:03] Guard #99 begins shift
#   [1518-11-05 00:45] falls asleep
#   [1518-11-05 00:55] wakes up
# INPUT

input = File.read('4.input').lines.sort

sleep = {}
sleep_time = nil
guard = nil
input.each do |line|
  raise line unless line =~ /\[1518-(\d\d)-(\d\d) (\d\d):(\d\d)\]/

  month, day, hour, minute = [$1, $2, $3, $4].map(&:to_i) # rubocop:todo Lint/UselessAssignment

  case line
  when /Guard #(\d+) begins shift/ then guard = $1.to_i
  when /falls asleep/
    raise line if hour.nonzero?

    sleep_time = minute
  when /wakes up/
    raise line if hour.nonzero?

    sleep[guard] ||= []
    sleep[guard] += (sleep_time...minute).to_a
  end
end

sleepiest_guard = sleep.max_by { |_id, minutes| minutes.length }.first
chosen_minute =
  sleep[sleepiest_guard].group_by(&:to_i).max_by do |_minute, items|
    items.length
  end.first
p sleepiest_guard * chosen_minute
