EXAMPLE = <<~TEXT
  32T3K 765
  T55J5 684
  KK677 28
  KTJJT 220
  QQQJA 483
TEXT

CARD_VALUES = { 'T' => 10, 'J' => 11, 'Q' => 12, 'K' => 13, 'A' => 14 }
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

def three_of_the_same?(cards)
  cards.each_cons(3).count { |x| x.uniq.size == 1 } == 1
end
