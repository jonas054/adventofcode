# input = 'dabAcCaCBAcCcaDA'

input = File.read('5.input').strip

def react(polymer)
  p polymer.length
  reacting = polymer.chars.each_cons(2).find do |a, b|
    a.downcase == b.downcase && a != b
  end
  if reacting
    polymer.sub(reacting.join, '')
  else
    polymer
  end
end

polymer = input
loop do
  new_polymer = react(polymer)
  break if new_polymer == polymer

  polymer = new_polymer
end

p polymer.length
