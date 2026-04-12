import re

EXAMPLE = """
1abc2
pqr3stu8vwx
a1b2c3d4e5f
treb7uchet
"""

def main(input):
    lines = input.strip().split('\n')
    total = 0
    for line in lines:
        digits = re.findall(r'\d', line)
        if digits:
            number = int(digits[0] + digits[-1])
            total += number
    return total

print(main(EXAMPLE)) # 142

with open('01.input') as file:
    print(main(file.read())) # 56049
