require './07'

CARD_VALUES['J'] = 1

def type(hand)
  cards = hand.chars.sort
  nr_of_jokers = cards.grep(/J/).size
  case cards.uniq.size
  when 1
    :five_of_a_kind
  when 2
    if three_of_the_same?(cards)
      nr_of_jokers == 0 ? :full_house : :five_of_a_kind
    else
      nr_of_jokers == 0 ? :four_of_a_kind : :five_of_a_kind
    end
  when 3
    if three_of_the_same?(cards)
      nr_of_jokers == 0 ? :three_of_a_kind : :four_of_a_kind
    else
      case nr_of_jokers
      when 0 then :two_pair
      when 1 then :full_house
      when 2 then :four_of_a_kind
      end
    end
  when 4
    nr_of_jokers == 0 ? :one_pair : :three_of_a_kind
  else
    nr_of_jokers == 0 ? :high_card : :one_pair
  end
end

p main(EXAMPLE) # 5905
p main(File.read('07.input')) # 252137472
