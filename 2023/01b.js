const EXAMPLE = `
two1nine
eightwothree
abcone2threexyz
xtwone3four
4nineeightseven2
zoneight234
7pqrstsixteen
`;

const reverseString = s => s.split('').reverse().join('');
const toNumber = s => s.length === 1 ? parseInt(s, 10) : DIGIT_NAMES.indexOf(s) + 1;

const DIGIT_NAMES = ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine'];
const FORWARD = new RegExp(`${DIGIT_NAMES.join('|')}|[0-9]`);
const BACKWARD = new RegExp(`${reverseString(DIGIT_NAMES.join('|'))}|[0-9]`);

const main = (input) => input.trim().split('\n').reduce(
  (sum, line) => sum +
    toNumber(line.match(FORWARD)[0]) * 10 +
    toNumber(reverseString(reverseString(line).match(BACKWARD)[0])),
  0
);


console.log(main(EXAMPLE)); // 281
console.log(main(require('fs').readFileSync('01.input', 'utf8'))); // 54530
