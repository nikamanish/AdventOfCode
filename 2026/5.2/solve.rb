# frozen_string_literal: true

buttons = File.read('input.txt').split(" ")
puts buttons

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

def get_button_combo_result(combo, initial)
  result = initial || 0

  combo.each do |button|
    if button.include?("bksp")
      res = backspace(result)
    elsif button.include?("oct")
      res = oct(result)
    elsif button.include?("->")
      from, to = button.gsub('[', '').gsub(']', '').split("->")
      res = replace(result, from, to)
    elsif button.include?("[*")
      by = button.gsub('[', '').gsub(']', '').gsub('*', '').to_i
      res = multiple(result, by)
    elsif button.include?("[/")
      by = button.gsub('[', '').gsub(']', '').gsub('/', '').to_i
      res = divide(result, by)
    else
      by = button.gsub('[', '').gsub(']', '').to_i
      res = append(result, by)
    end

    result = res unless res > 9999
  end

  result
end

def solve(buttons)
  map = {}
  combo_res_map = { [] => 0 }

  while true
    new_combos = {}
    combo_res_map.each do |prev_combo, res|
      buttons.each do |button|
        new_res = get_button_combo_result([button], res)
        next if new_res > 9999
        next if map[new_res]

        map[new_res] = true
        new_combo = [*prev_combo, button]
        new_combos[new_combo] = new_res
      end
    end

    puts new_combos.size
    puts combo_res_map.size
    puts "-------------"
    if new_combos.size == 0
      return map.keys.reduce(:+)
    else
      combo_res_map.merge!(new_combos)
    end
  end
end

puts solve(buttons)