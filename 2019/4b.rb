def valid?(password)
  password.length == 6 &&
    password.chars.each_cons(2).all? { _1 <= _2 } &&
    password.scan(/((\d)\2*)/).map(&:first).any? { _1.length == 2 }
end

p(('272091'..'815432').count { valid?(_1) })
