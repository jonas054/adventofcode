EXAMPLE = <<~TEXT
  32T3K 765
  T55J5 684
  KK677 28
  KTJJT 220
  QQQJA 483
TEXT

CARD_VALUES = { 'J' => 1, 'T' => 10, 'Q' => 12, 'K' => 13, 'A' => 14 }
TYPE_VALUES = { high_card: 1, one_pair: 2, two_pair: 3, three_of_a_kind: 4,
                full_house: 5, four_of_a_kind: 6, five_of_a_kind: 7 }

def main(input)
  input.lines
       .map { { hand: $1, bid: $2.to_i } if _1 =~ /^([1-9TJQKA]+) +(\d+)/ }
       .sort { compare(_1[:hand], _2[:hand]) }
       .each_with_index
       .sum { |v, ix| v[:bid] * (ix + 1) }
end

def compare(hand_a, hand_b)
  cmp = TYPE_VALUES[type(hand_a)] <=> TYPE_VALUES[type(hand_b)]
  return cmp if cmp != 0

  (0...5).each do |ix|
    cmp = card_value(hand_a[ix]) <=> card_value(hand_b[ix])
    return cmp if cmp != 0
  end
  0
end

def card_value(card) = CARD_VALUES[card] || card.to_i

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

def three_of_the_same?(cards)
  cards.each_cons(3).count { |x| x.uniq.size == 1 } == 1
end

p main(EXAMPLE) # 5905
p main(File.read('07.input')) # 252137472
