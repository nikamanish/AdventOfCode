# frozen_string_literal: true

raw = File.read('input.txt')
sequence = "oygbvr"

new_seq = raw.split("")
new_seq.sort_by! { |a| -sequence.index(a) || 0 }

puts new_seq.join('')

distance = 0

new_seq.each do |turn|
  index = sequence.index(turn) || 0
  # puts index
  distance += (index + 1)

  front = sequence[(index + 1)...]
  back = sequence[0..index]

  # puts '--------'
  # puts front
  # puts back
  # puts sequence
  # puts '--------'

  sequence = front + back
end

puts distance