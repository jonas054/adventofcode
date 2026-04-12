def main(input)
  boxes = {}

  input.chomp.split(',').map do |step|
    case step
    # If the operation character is a dash (-), go to the relevant box and remove the
    # lens with the given label if it is present in the box. Then, move any remaining
    # lenses as far forward in the box as they can go without changing their order,
    # filling any space made by removing the indicated lens. (If no lens in that box has
    # the given label, nothing happens.)
    when /^([a-z]+)-$/
      label = $1
      h = hash(label)
      index = boxes[h]&.index { _1.split.first == label }
      boxes[h].delete_at(index) if index
    # If the operation character is an equals sign (=), it will be followed by a number
    # indicating the focal length of the lens that needs to go into the relevant box; be
    # sure to use the label maker to mark the lens with the label given in the beginning
    # of the step so you can find it later.
    when /^([a-z]+)=(\d+)$/
      label, number = $1, $2
      h = hash(label)
      boxes[h] ||= []
      index = boxes[h].index { _1.split.first == label }
      value = "#{label} #{number}"
      # There are two possible situations:
      if index
        # If there is already a lens in the box with the same label, replace the old lens
        # with the new lens: remove the old lens and put the new lens in its place, not
        # moving any other lenses in the box.
        boxes[h][index] = value
      else
        # If there is not already a lens in the box with the same label, add the lens to
        # the box immediately behind any lenses already in the box. Don't move any of the
        # other lenses when you do this. If there aren't any lenses in the box, the new
        # lens goes all the way to the front of the box.
        boxes[h] << value
      end
    end
  end

  boxes.sum do |hash, values|
    values.each_with_index.sum { |v, ix| (hash + 1) * (ix + 1) * v.split.last.to_i }
  end
end

def hash(text) = text.chars.reduce(0) { |a, e| ((a + e.ord) * 17) % 256 }

assert_equal 145, main('rn=1,cm-,qp=3,cm=2,qp-,pc=4,ot=9,ab=5,pc-,pc=6,ot=7')
assert_equal 229_271, main(File.read('15.input'))
green 'ok'
