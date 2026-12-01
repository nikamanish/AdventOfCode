# frozen_string_literal: true

raw = File.read('input.txt').split("\n").map(&:to_i)

map = {}
raw.each do |num|
  map[num] ||= 0
  map[num] += 1
end

sorted = map.sort_by { |key, value| value }.first(3).to_h
puts sorted
puts sorted.keys.reduce(:*)