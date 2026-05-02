# input = 'dabAcCaCBAcCcaDA'

INPUT = File.read('5.input').strip

def react(polymer)
  reacting = polymer.chars.each_cons(2).find do |a, b|
    a.downcase == b.downcase && a != b
  end
  if reacting
    polymer.sub(reacting.join, '')
  else
    polymer
  end
end

@result = {}

def run(candidate)
  p candidate
  polymer = INPUT.gsub(/#{candidate}/i, '')
  loop do
    new_polymer = react(polymer)
    break if new_polymer == polymer

    polymer = new_polymer
  end

  @result[candidate] = polymer.length
end

INPUT.downcase.chars.uniq.sort.each { |candidate| run(candidate) }

pp @result.sort_by { |_candidate, length| length }.to_a
