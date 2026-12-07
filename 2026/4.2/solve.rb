# frozen_string_literal: true

codes = [File.read('input.txt').split("\n").join('')]

puts codes.length

def get_instruction_count(code)
  code_elements = code.split('')
  code_len = code_elements.length

  return 1 if code_elements.all? { |c| c === "?" }

  code_len.times do |i|
    len = i + 1
    instruction = '?' * len

    is_valid = true
    code_elements.each_with_index do |code_element, code_index|
      next if code_element === '?'

      pos = code_index % len

      if instruction[pos] == '?'
        instruction[pos] = code_element
      elsif instruction[pos] != code_element
        is_valid = false
        break
      end
    end

    return len if is_valid
  end
end

ctr = 0
codes.each do |code|
  ctr += get_instruction_count(code)
end

puts ctr
