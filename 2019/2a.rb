# input = '1,9,10,3,2,3,11,0,99,30,40,50'

def run(input, replacements = [])
  program = input.split(',').map(&:to_i)

  replacements.each { |pos, value| program[pos] = value }
  pc = 0
  loop do
    opcode = program[pc]
    case opcode
    when 1, 2
      src1 = program[pc + 1]
      src2 = program[pc + 2]
      dest = program[pc + 3]
      program[dest] =
        opcode == 1 ? program[src1] + program[src2] : program[src1] * program[src2]
      pc += 4
    when 99
      return program
    else
      raise "Unknown opcode #{opcode} at position #{pc}"
    end
  end
end

p run('1,0,0,0,99')
p run('2,3,0,3,99')
p run('2,4,4,5,99,0')
p run('1,1,1,4,99,5,6,0,99')

p run(File.read('2.input').chomp, [[1, 12], [2, 2]])[0]
