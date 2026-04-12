require 'digest'

def main(door_id)
  password = ''
  1_000_000_000_000.times do |ix|
    hash = Digest::MD5.hexdigest("#{door_id}#{ix}")
    password << hash[5] if hash[0, 5] == '00000'
    return password if password.length == 8
  end
end

puts main('abc') # 18f47a30
puts main('ugkcyxxp') # d4cd2ee1
