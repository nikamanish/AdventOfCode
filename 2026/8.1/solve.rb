# frozen_string_literal: true

elements = File.read('input.txt').split("\n").map { |ele| ele.split(" ")[-1] }

seed = elements[0]
password_start = elements[1].to_i
password_length = elements[2].to_i

pp seed, password_start, password_length

def apply_password_step(prev, n)
  subs = prev[(n-1)...(n-1+n)]
  res = prev + subs.reverse
  # puts res

  res
end

final_password = seed
ctr = 1

while final_password.length < password_start + password_length
  final_password = apply_password_step(final_password, ctr)
  ctr += 1
end

puts final_password
puts final_password[(password_start-1)...(password_start-1+password_length)]

