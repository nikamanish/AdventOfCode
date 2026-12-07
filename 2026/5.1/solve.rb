# frozen_string_literal: true

buttons = File.read('input.txt').split(" ")
puts buttons

button_combos = { 0 => [[]] }
(1..3).each do |presses|
  button_combos[presses] ||= []

  button_combos[presses - 1].each do |prev_combo|
    buttons.each do |button|
      button_combos[presses] << [*prev_combo, button]
    end
  end
end

# pp button_combos

def backspace(num)
  (num.to_s[0..-2] || "0").to_i
end

def oct(num)
  (num.to_s(8)).to_i
end

def replace(num, from, to)
  num.to_s.gsub(from, to).to_i
end

def multiple(num, by)
  num * by
end

def divide(num, by)
  (num / by).floor
end

def append(num, by)
  (num.to_s + by.to_s).to_i
end

def get_button_combo_result(combo)
  result = 0

  combo.each do |button|
    if button.include?("bksp")
      result = backspace(result)
    elsif button.include?("oct")
      result = oct(result)
    elsif button.include?("->")
      from, to = button.gsub('[', '').gsub(']', '').split("->")
      result = replace(result, from, to)
    elsif button.include?("[*")
      by = button.gsub('[', '').gsub(']', '').gsub('*', '').to_i
      result = multiple(result, by)
    elsif button.include?("[/")
      by = button.gsub('[', '').gsub(']', '').gsub('/', '').to_i
      result = divide(result, by)
    else
      by = button.gsub('[', '').gsub(']', '').to_i
      result = append(result, by)
    end
  end

  result
end

map = {}
combo_map = {}

button_combos.values.flatten(1).each do |combo|
  res = get_button_combo_result(combo)
  map[res] = true
  combo_map[res] = combo
end

pp map.sort.to_h
pp combo_map.sort.to_h

puts map.keys.reduce(:+)