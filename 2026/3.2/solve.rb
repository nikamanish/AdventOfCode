# frozen_string_literal: true

input = File.read('input.txt').split("\n").map { |line| line.split('') }
puts input.length, input[0].length

input_size = input.length
ctr = 0

for i in 0..(input_size - 1)
  for j in 0..(input_size - 1)
    for size_i in 1..(input_size - 1)
      for size_j in 0..(input_size - 1)
        top_left = [i, j]
        top_right = [i + size_i, j + size_j]
        bottom_left = [i - size_j, j + size_i]
        bottom_right = [i + (size_i - size_j), j + (size_i + size_j)]
        positions = [top_left, top_right, bottom_left, bottom_right]

        next if positions.any? { |p| p[0] < 0 || p[1] < 0 || p[0] >= input_size || p[1] >= input_size }

        if positions.all? { |p| input[p[0]][p[1]] === "#" }
          # puts positions.map{ |p| p.join(',') }.join(" ")
          ctr += 1
        end
      end
    end
  end
end

puts ctr