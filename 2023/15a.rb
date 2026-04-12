def main(input) = input.chomp.split(',').sum { hash(_1.chars) }

def hash(chars) = chars.reduce(0) { ((_1 + _2.ord) * 17) % 256 }

assert_equal 52, main('HASH')
assert_equal 1320, main('rn=1,cm-,qp=3,cm=2,qp-,pc=4,ot=9,ab=5,pc-,pc=6,ot=7')
assert_equal 522_547, main(File.read('15.input'))
green 'ok'
