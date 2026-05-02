EXAMPLE = <<~TEXT.freeze
  aaaaa-bbb-z-y-x-123[abxyz] is a real room because the most common letters are a (5), b (3), and then a tie between x, y, and z, which are listed alphabetically.
  a-b-c-d-e-f-g-h-987[abcde] is a real room because although the letters are all tied (1 of each), the first five are listed alphabetically.
  not-a-real-room-404[oarel] is a real room.
  totally-real-room-200[decoy] is not.
TEXT

def main(input)
  sum = 0
  run(input) { |_letters, sector_id| sum += sector_id }
  sum
end

def run(input)
  input.lines.each do |line|
    line =~ /^([a-z-]+)-(\d+)\[([a-z]+)\]/
    letters, sector_id, checksum = $1.chars - ['-'], $2.to_i, $3
    word = letters.group_by(&:to_s)
                  .group_by { _2.length }
                  .transform_values { it.map(&:first).sort }
                  .sort
                  .reverse
                  .to_h
                  .values
                  .flatten
                  .first(5)
                  .join
    yield letters, sector_id if word == checksum
  end
end

if $PROGRAM_NAME == __FILE__
  p main(EXAMPLE) # 1514
  p main(File.read('4.input')) # 173787
end
