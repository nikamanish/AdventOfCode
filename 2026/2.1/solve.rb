# frozen_string_literal: true

raw = File.read('input.txt').split("")
sequence = "oygbvr"

distance = 0

raw.each do |turn|
  index = sequence.index(turn) || 0
  puts index
  distance += (index + 1)

  front = sequence[(index + 1)...]
  back = sequence[0..index]

  puts '--------'
  puts front
  puts back
  puts sequence
  puts '--------'

  sequence = front + back
end

puts distance