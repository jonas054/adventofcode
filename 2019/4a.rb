def valid?(password)
  password.length == 6 &&
    password.chars.each_cons(2).all? { _1 <= _2 } &&
    password.chars.each_cons(2).any? { _1 == _2 }
end

p %w[111111 223450 123789 11111].count { valid?(_1) }
p(('272091'..'815432').count { valid?(_1) })
