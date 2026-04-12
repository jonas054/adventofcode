require './01a'

def blocks_away_from_revisited_place(path)
  visited = [0]
  blocks_away(path) do |position|
    return manhattan_distance(position) if visited.include?(position)

    visited << position
  end
end

p blocks_away_from_revisited_place('R8, R4, R4, R8') # 4

p blocks_away_from_revisited_place(File.read('01.input')) # 141
