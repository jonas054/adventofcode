require './02a'

keys = ['  1  ',
        ' 234 ',
        '56789',
        ' ABC ',
        '  D  ']
puts run(EXAMPLE, keys, 0, 2) # 5DB3
puts run(File.read('02.input'), keys, 0, 2) # A47DA
