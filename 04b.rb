require './04'

def main(input)
  @table = input.lines.to_h do |line|
    card_nr, winning, mine = parse(line)
    [card_nr, (winning & mine).size]
  end
  @table.keys.sum { total_cards(_1) }
end

def total_cards(card_nr)
  1 + ((card_nr + 1)..(card_nr + @table[card_nr])).sum { total_cards(_1) }
end

p main(EXAMPLE) # 30
p main(File.read('04.input')) # 9425061
