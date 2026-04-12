require 'digest'

def main(door_id)
  password = '_' * 8
  1_000_000_000_000.times do |ix|
    hash = Digest::MD5.hexdigest("#{door_id}#{ix}")
    next if hash !~ /^00000[0-7]/

    pos = hash[5].to_i
    password[pos] = hash[6] if password[pos] == '_'
    return password unless password.include?('_')
  end
end

puts main('abc') # 05ace8e3
puts main('ugkcyxxp') # f2c730e5
