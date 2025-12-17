# frozen_string_literal: true

dial = 50
p File.read('input.txt').lines.count { (dial = (dial + _1.tr('LR', '- ').to_i) % 100).zero? }.to_i
