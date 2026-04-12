require './04a'

ALPHABET_LENGTH = 'z'.ord - 'a'.ord + 1

def main(input)
  run(input) do |letters, sector_id|
    phrase = letters.map do |lt|
      ((lt.ord - 'a'.ord + sector_id) % ALPHABET_LENGTH + 'a'.ord).chr
    end
    puts sector_id if phrase.join == 'northpoleobjectstorage'
  end
end

main(File.read('4.input')) # 548
