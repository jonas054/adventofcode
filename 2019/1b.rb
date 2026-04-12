def fuel(mass)
  return 0 if mass.zero?

  amount = [(mass / 3) - 2, 0].max
  amount + fuel(amount)
end

p fuel(12)
p fuel(14)
p fuel(1969)
p fuel(100_756)

p File.read('1.input').split.map(&:to_i).map { fuel(_1) }.sum # 5216273
