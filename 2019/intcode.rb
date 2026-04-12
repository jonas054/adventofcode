class Intcode
  POSITION_MODE = 0
  IMMEDIATE_MODE = 1
  ADD, MULTIPLY, INPUT, OUTPUT, JUMP_IF_TRUE, JUMP_IF_FALSE, LESS_THAN, EQUALS =
    (1..8).to_a

  def self.run(program_text, input = nil, replacements = [])
    program = program_text.split(',').map(&:to_i)

    replacements.each { |pos, value| program[pos] = value }
    pc = 0
    loop do
      opcode, mode1, mode2, mode3 = parse_operation(program[pc])
      raise if mode3 == IMMEDIATE_MODE

      params = program[pc + 1, 3]
      first_value = mode1 == POSITION_MODE ? program[params[0]] : params[0] if params[0]
      second_value = mode2 == POSITION_MODE ? program[params[1]] : params[1] if params[1]

      case opcode
      when ADD, MULTIPLY
        program[params[2]] = first_value.send(opcode == ADD ? :+ : :*, second_value)
        pc += 4
      when INPUT
        raise if mode1 == IMMEDIATE_MODE

        program[params[0]] = input
        pc += 2
      when OUTPUT
        yield first_value
        pc += 2
      when JUMP_IF_TRUE, JUMP_IF_FALSE
        pc = if (opcode == JUMP_IF_TRUE && first_value.nonzero?) ||
                (opcode == JUMP_IF_FALSE && first_value.zero?)
               second_value
             else
               pc + 3
             end
      when LESS_THAN, EQUALS
        condition_fulfilled = first_value.send(opcode == LESS_THAN ? :< : :==,
                                               second_value)
        program[params[2]] = condition_fulfilled ? 1 : 0
        pc += 4
      when 99
        return program
      else
        raise "Unknown opcode #{opcode} at position #{pc}"
      end
    end
  end

  def self.parse_operation(operation_number)
    operation = format('%02d', operation_number)
    [operation[-2..].to_i,
     Integer(operation[-3] || 0),
     Integer(operation[-4] || 0),
     Integer(operation[-5] || 0)]
  end
end
