require './07'

def type(hand)
  cards = hand.chars.sort
  case cards.uniq.size
  when 1 then :five_of_a_kind
  when 2 then three_of_the_same?(cards) ? :full_house : :four_of_a_kind
  when 3 then three_of_the_same?(cards) ? :three_of_a_kind : :two_pair
  when 4 then :one_pair
  else :high_card
  end
end

def nr_of_sequences(cards, length)
  cards.each_cons(length).count { |x| x.uniq.size == 1 }
end

p main(EXAMPLE) # 6440
p main(File.read('07.input')) # 249483956
