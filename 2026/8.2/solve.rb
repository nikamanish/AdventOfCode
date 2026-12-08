# frozen_string_literal: true

elements = File.read('input.txt').split("\n").map { |ele| ele.split(" ")[-1] }

seed = elements[0]
password_start = elements[1].to_i + 100000000000000
password_length = elements[2].to_i

pp seed, password_start, password_length

# def apply_password_step(prev, n, seed)
#   subs = prev[(n-1)...(n-1+n)]
#   reverse = subs.reverse
#   res = prev + reverse
#   # puts res
#   # puts res.chars.map { |char| seed.index(char) }.join('')
#   puts reverse.chars.map { |char| seed.index(char) }.join('')
#   # puts reverse
#
#   res
# end
#
# final_password = seed
# ctr = 1
#
# while final_password.length < password_start + password_length
#   final_password = apply_password_step(final_password, ctr, seed)
#   ctr += 1
#   # puts ctr if ctr % 10000 == 0
# end
#
# # puts final_password
# puts final_password[(password_start-1)...(password_start-1+password_length)]

# final_count = password_start + password_length
#
# n = 1
# res = seed.length
#
# while res <= final_count
#   n += 1
#   res = n * (n + 1) / 2 + seed.length - 1
# end
#
# steps = n - 1
# puts steps

# lookup = [1, 2, 3, 4, 5, 6, 7, 0]
# row = [0]

# (0..1000).each do |i|
#   removed = row.pop
#
#   # pp [lookup[i * 2 + 1], lookup[i * 2]]
#   row.prepend(lookup[i * 2 + 1], lookup[i * 2])
#   # pp ["row", row.join]
#
#   lookup.append(*row)
#   # pp ["lu", i, removed, lookup.join]
# end
#
# # pp row
# puts row.join('')

def find_row_number(index, seed)
  seed_len = seed.length
  final_index = index - seed_len
  n = 1
  res = 0

  while res <= final_index
    res = n * (n + 1) / 2
    n += 1
  end

  n - 1
end

puts "-------------------------------"
row = find_row_number(password_start, seed)
puts row

def get_row_start(row, seed)
  (row - 1) * row / 2
end

row_start = get_row_start(row, seed)
puts row_start

def get_offset(index, row_start, seed)
  index - row_start - seed.length
end

offset = get_offset(password_start, row_start, seed)
puts offset

def get_letter_at(index, seed)
  runner = index
  while runner >= seed.length
    row = find_row_number(runner, seed)
    row_start = get_row_start(row, seed)
    offset = get_offset(runner, row_start, seed)
    # pp "------------------------------"
    # pp ["initial", index, runner, row_start, row, offset]

    new_row = row - (offset / 2)
    new_offset = offset % 2
    # pp ["new row, offset", new_row, new_offset]

    runner = new_offset == 0 ? (2 * (new_row - 1)) : (2 * (new_row - 1) - 1)
    # runner = 2 * new_row + new_offset
    # pp ["new runner", runner]
    # pp "------------------------------"
  end

  # pp "****************************"
  # pp ["final", runner]
  # pp "****************************"
  # pp "        "
  # pp "        "
  seed[runner]
end

final_password = ""
(0...password_length).each do |i|
  final_password += get_letter_at(password_start - 1 + i, seed)
end

puts final_password